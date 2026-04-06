/// Interface for the on-device LLM inference service.
/// The implementation lives in the llama_flutter plugin package.
abstract interface class ILlamaService {
  Future<void> loadModel(String modelPath);

  /// Streams generated tokens for the given [prompt].
  /// Runs in a background isolate; the returned stream is safe to listen
  /// from the main isolate.
  Stream<String> generateTokens(String prompt, {int maxTokens = 512});

  Future<void> dispose();
  bool get isModelLoaded;
}
