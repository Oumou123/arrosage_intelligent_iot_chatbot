class HFTranslationDto {
  final String translatedText;

  HFTranslationDto(this.translatedText);

  factory HFTranslationDto.fromJson(Map<String, dynamic> json) {
    return HFTranslationDto(json['translation_text']);
  }
}
