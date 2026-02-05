import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceSearchService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  bool _isAvailable = false;

  Future<bool> initialize() async {
    _isAvailable = await _speech.initialize(
      onError: (error) {
        // Handle speech recognition error
      },
      onStatus: (status) {
        // Handle speech recognition status
      },
    );
    return _isAvailable;
  }

  bool get isAvailable => _isAvailable;
  bool get isListening => _isListening;

  Future<String?> startListening() async {
    if (!_isAvailable) {
      await initialize();
    }

    if (!_isAvailable) {
      return null;
    }

    String? result;
    _isListening = true;

    await _speech.listen(
      onResult: (val) {
        result = val.recognizedWords;
        if (val.finalResult) {
          _isListening = false;
        }
      },
      listenFor: const Duration(seconds: 5),
      pauseFor: const Duration(seconds: 3),
      localeId: 'fr_FR', // French for Tunisia
    );

    return result;
  }

  void stopListening() {
    if (_isListening) {
      _speech.stop();
      _isListening = false;
    }
  }

  void cancel() {
    _speech.cancel();
    _isListening = false;
  }

  String? processQuery(String query) {
    // Process voice query and extract intent
    query = query.toLowerCase();
    
    if (query.contains('dangereux') || query.contains('dangereuse')) {
      return 'dangerous';
    } else if (query.contains('éviter') || query.contains('évite')) {
      return 'avoid';
    } else if (query.contains('fermée') || query.contains('fermé')) {
      return 'closed';
    } else if (query.contains('état') || query.contains('condition')) {
      return 'status';
    }
    
    return null;
  }
}
