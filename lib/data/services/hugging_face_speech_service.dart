import '../../domain/entities/speech_service.dart';
import '../datasources/remote/huggingface_remote_datasource.dart';

class HuggingFaceSpeechService implements SpeechService {
  final HuggingFaceRemoteDatasource datasource;

  HuggingFaceSpeechService(this.datasource);

  @override
  Future<void> speak({
    required String text,
    required String language,
  }) async {
    if (language == 'wo') {
      await datasource.speakWolof(text);
    } else {
      await datasource.speakFrench(text);
    }
  }
}
