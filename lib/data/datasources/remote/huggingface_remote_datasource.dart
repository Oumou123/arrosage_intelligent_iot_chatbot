abstract class HuggingFaceRemoteDatasource {
  Future<String> translateWoToFr(String text);
  Future<String> translateFrToWo(String text);

  Future<void> speakFrench(String text);
  Future<void> speakWolof(String text);

}
