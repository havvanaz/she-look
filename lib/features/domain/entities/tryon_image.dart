class TryOnImage {
  final String id;
  final String originalImageUrl;
  final String generatedImageUrl;
  final String hairStyle;
  final String? hairColor;

  TryOnImage({
    required this.id,
    required this.originalImageUrl,
    required this.generatedImageUrl,
    required this.hairStyle,
    this.hairColor,
  });
}
