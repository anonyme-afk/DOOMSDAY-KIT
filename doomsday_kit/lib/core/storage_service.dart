import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

final storageServiceProvider = Provider((ref) => StorageService());

class StorageService {
  Directory? _appDir;

  Future<void> init() async {
    _appDir = await getApplicationDocumentsDirectory();
  }

  Future<String> getFilePath(String resourceId) async {
    if (_appDir == null) await init();
    final dir = Directory(p.join(_appDir!.path, 'resources'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    // Using simple extension, ideally this comes from Manifest
    return p.join(dir.path, '$resourceId.dat'); 
  }

  Future<void> markResourceAvailable(String resourceId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('res_$resourceId', true);
  }

  Future<bool> isResourceAvailable(String resourceId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('res_$resourceId') ?? false;
  }

  Future<void> deleteResource(String resourceId) async {
    final path = await getFilePath(resourceId);
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('res_$resourceId');
  }

  Future<Map<String, int>> getStorageMetrics() async {
    if (_appDir == null) await init();
    int used = 0;
    int free = 0;

    final dir = Directory(p.join(_appDir!.path, 'resources'));
    if (await dir.exists()) {
      final files = dir.listSync(recursive: true);
      for (var entity in files) {
        if (entity is File) {
          used += await entity.length();
        }
      }
    }

    try {
      // NOTE: Getting actual device free space requires platform channels.
      // This is a placeholder standard behavior.
      free = 8 * 1024 * 1024 * 1024; // Dummy 8GB free
    } catch (_) {}

    return {'used': used, 'free': free};
  }
}
