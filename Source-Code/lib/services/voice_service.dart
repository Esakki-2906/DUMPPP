class VoiceService {
  bool _isRecording = false;
  bool get isRecording => _isRecording;

  Future<void> startRecording() async {
    _isRecording = true;
  }

  Future<String?> stopRecording() async {
    _isRecording = false;
    return null;
  }
}
