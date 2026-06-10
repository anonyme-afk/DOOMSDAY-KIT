import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:doomsday_kit/core/storage_service.dart';

final aiServiceProvider = Provider((ref) => AiService(ref.read(storageServiceProvider)));

class AiService {
  final StorageService _storageService;
  bool _isModelLoaded = false;
  
  // Represents context memory
  final List<Map<String, String>> _contextWindow = [];

  AiService(this._storageService);

  Future<void> init() async {
    bool hasModel = await _storageService.isResourceAvailable('gemma3_1b');
    if (hasModel) {
      // Here we would initialize the mediapipe LlmInference bindings
      // e.g. LlmInference.createFromOptions(path: await _storageService.getFilePath('gemma3_1b'));
      _isModelLoaded = true;
    }
  }

  bool get isReady => _isModelLoaded;

  Stream<String> generateResponse(String prompt, {String? imagePath}) async* {
    if (!_isModelLoaded) {
      yield "ALART: AI model not found locally. Please connect to internet and download it from the Status panel.";
      return;
    }

    _contextWindow.add({"role": "user", "content": prompt});
    if (_contextWindow.length > 20) {
      _contextWindow.removeRange(0, 2); // Keep last 10 pairs (20 messages)
    }

    // Mock streaming response because real MediaPipe requires C++ bindings
    String response = "Offline inference response to: $prompt. (Mocking Gemma 3 output)";
    String buffer = "";
    
    for (var i = 0; i < response.length; i++) {
      buffer += response[i];
      yield buffer;
      await Future.delayed(const Duration(milliseconds: 20));
    }
    
    _contextWindow.add({"role": "model", "content": response});
  }

  void clearMemory() {
    _contextWindow.clear();
  }
}
