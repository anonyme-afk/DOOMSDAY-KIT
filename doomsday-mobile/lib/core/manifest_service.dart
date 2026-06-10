import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:doomsday_kit/models/manifest_model.dart';
import 'package:doomsday_kit/models/resource_model.dart';

final manifestServiceProvider = Provider((ref) => ManifestService());

class ManifestService {
  static const String _manifestUrl =
      'https://raw.githubusercontent.com/USERNAME/doomsday-kit-manifest/main/manifest.json';
  static const String _localManifestKey = 'local_manifest';

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  Future<ManifestModel?> fetchManifest() async {
    try {
      final response = await _dio.get(_manifestUrl);
      if (response.statusCode == 200) {
        final data = json.decode(response.data is String ? response.data : json.encode(response.data));
        final manifest = ManifestModel.fromJson(data);
        await _saveManifestLocal(manifest);
        return manifest;
      }
    } catch (e) {
      print('Network failed, falling back to local manifest: $e');
    }
    return _getLocalManifest();
  }

  Future<void> _saveManifestLocal(ManifestModel manifest) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localManifestKey, json.encode(manifest.toJson()));
  }

  Future<ManifestModel?> _getLocalManifest() async {
    final prefs = await SharedPreferences.getInstance();
    final dataString = prefs.getString(_localManifestKey);
    if (dataString != null) {
      try {
        return ManifestModel.fromJson(json.decode(dataString));
      } catch (e) {
        print('Error parsing local manifest: $e');
      }
    }
    return null;
  }

  /// Compares local resources with remote, returns list of resources that need updating.
  List<ResourceModel> getUpdatesNeeded(ManifestModel remote, ManifestModel local) {
    List<ResourceModel> updates = [];
    final localMap = {for (var r in local.resources) r.id: r};

    for (var remoteRes in remote.resources) {
      final localRes = localMap[remoteRes.id];
      if (localRes == null) {
        // Not downloaded yet, but required or previously selected
        if (remoteRes.isRequired) {
          updates.add(remoteRes);
        }
      } else {
        // Existing resource, check version
        if (remoteRes.version != localRes.version) {
          updates.add(remoteRes);
        }
      }
    }
    return updates;
  }

  bool isMajorUpdate(String oldVersion, String newVersion) {
    // E.g. "2025-01" vs "2026-01" -> major. "1.0.0" vs "2.0.0" -> major.
    final oldParts = oldVersion.split(RegExp(r'[-.]'));
    final newParts = newVersion.split(RegExp(r'[-.]'));
    if (oldParts.isNotEmpty && newParts.isNotEmpty) {
      return oldParts[0] != newParts[0];
    }
    return false;
  }
}
