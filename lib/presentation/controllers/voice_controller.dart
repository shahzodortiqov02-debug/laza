import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class VoiceController {
  VoiceController._internal();
  static final VoiceController instance = VoiceController._internal();

  final stt.SpeechToText _speech = stt.SpeechToText();
  final ValueNotifier<bool> isListening = ValueNotifier<bool>(false);
  final ValueNotifier<String> lastWords = ValueNotifier<String>('');
  bool _isInitialized = false;

  Future<bool> initialize() async {
    if (_isInitialized) return true;
    
    try {
      _isInitialized = await _speech.initialize(
        onStatus: (status) {
          debugPrint('Speech Status: $status');
          if (status == 'done' || status == 'notListening') {
            isListening.value = false;
          }
        },
        onError: (errorNotification) {
          isListening.value = false;
          debugPrint('Speech Error: ${errorNotification.errorMsg}');
        },
      );
    } catch (e) {
      debugPrint('Speech Initialization Failed: $e');
      _isInitialized = false;
    }
    return _isInitialized;
  }

  Future<void> startListening(Function(String) onResult) async {
    if (isListening.value) return;

    if (Platform.isAndroid || Platform.isIOS) {
      var status = await Permission.microphone.request();
      if (!status.isGranted) {
        debugPrint('Microphone permission denied');
        return;
      }
    }

    bool available = await initialize();
    if (available) {
      isListening.value = true;
      _speech.listen(
        onResult: (result) {
          lastWords.value = result.recognizedWords;
          onResult(result.recognizedWords);
          if (result.finalResult) {
            isListening.value = false;
          }
        },
        listenFor: const Duration(seconds: 10),
        pauseFor: const Duration(seconds: 3),
        cancelOnError: true,
        partialResults: true,
      );
    } else {
      debugPrint('Speech recognition not available on this device');
    }
  }

  Future<void> stopListening() async {
    await _speech.stop();
    isListening.value = false;
  }
}
