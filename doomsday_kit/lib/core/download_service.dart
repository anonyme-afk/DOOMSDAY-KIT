import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto/crypto.dart';
import 'package:doomsday_kit/models/download_state.dart';
import 'package:doomsday_kit/core/storage_service.dart';

final downloadServiceProvider = Provider((ref) => DownloadService(ref.read(storageServiceProvider)));

class DownloadService {
  final StorageService _storageService;
  final Dio _dio = Dio();
  
  // Track active downloads
  final Map<String, StreamController<DownloadState>> _activeDownloads = {};
  final Map<String, CancelToken> _cancelTokens = {};

  // Queue to limit concurrent downloads to 1
  final List<void Function()> _queue = [];
  bool _isDownloading = false;

  DownloadService(this._storageService);

  Stream<DownloadState> getDownloadStream(String resourceId) {
    if (!_activeDownloads.containsKey(resourceId)) {
      _activeDownloads[resourceId] = StreamController<DownloadState>.broadcast();
    }
    return _activeDownloads[resourceId]!.stream;
  }

  void queueDownload(String resourceId, String url, String expectedSha256) {
    _queue.add(() => _startDownload(resourceId, url, expectedSha256));
    _processQueue();
  }

  void _processQueue() {
    if (_isDownloading || _queue.isEmpty) return;
    _isDownloading = true;
    final next = _queue.removeAt(0);
    next.call();
  }

  Future<void> _startDownload(String id, String url, String expectedSha256) async {
    _initStream(id);
    _cancelTokens[id] = CancelToken();

    final savePath = await _storageService.getFilePath(id);
    final file = File(savePath);
    int startBytes = 0;

    if (await file.exists()) {
      startBytes = await file.length();
    }

    int retryCount = 0;
    const maxRetries = 3;

    while (retryCount < maxRetries) {
      try {
        _emit(id, DownloadState(resourceId: id, status: DownloadStatus.downloading, progress: 0.0));

        await _dio.download(
          url,
          savePath,
          cancelToken: _cancelTokens[id],
          options: Options(
            headers: startBytes > 0 ? {'Range': 'bytes=$startBytes-'} : null,
          ),
          onReceiveProgress: (received, total) {
            if (total != -1) {
              double p = (startBytes + received) / (startBytes + total);
              _emit(id, DownloadState(resourceId: id, status: DownloadStatus.downloading, progress: p));
            }
          },
        );

        // Verification phase
        _emit(id, DownloadState(resourceId: id, status: DownloadStatus.verifying, progress: 1.0));
        bool isValid = await _verifySha256(file, expectedSha256);
        
        if (isValid) {
          _emit(id, DownloadState(resourceId: id, status: DownloadStatus.completed, progress: 1.0));
          await _storageService.markResourceAvailable(id);
        } else {
          throw Exception("SHA256 checksum mismatch");
        }
        break; // Success

      } on DioException catch (e) {
        if (CancelToken.isCancel(e)) {
          _emit(id, DownloadState(resourceId: id, status: DownloadStatus.paused));
          break;
        }
        retryCount++;
        if (retryCount >= maxRetries) {
          _emit(id, DownloadState(resourceId: id, status: DownloadStatus.failed, error: e.message));
        } else {
          await Future.delayed(Duration(seconds: 2 * retryCount)); // Exponential backoff
        }
      } catch (e) {
        _emit(id, DownloadState(resourceId: id, status: DownloadStatus.failed, error: e.toString()));
        break;
      }
    }

    _activeDownloads[id]?.close();
    _activeDownloads.remove(id);
    _cancelTokens.remove(id);
    _isDownloading = false;
    _processQueue();
  }

  void pauseDownload(String resourceId) {
    _cancelTokens[resourceId]?.cancel("Paused by user");
  }

  Future<bool> _verifySha256(File file, String expectedHex) async {
    // Note: for large files like 1.2GB models, streaming hash is required
    final stream = file.openRead();
    final hash = await sha256.bind(stream).first;
    return hash.toString() == expectedHex;
  }

  void _initStream(String id) {
    if (!_activeDownloads.containsKey(id) || _activeDownloads[id]!.isClosed) {
      _activeDownloads[id] = StreamController<DownloadState>.broadcast();
    }
  }

  void _emit(String id, DownloadState state) {
    _activeDownloads[id]?.add(state);
  }
}
