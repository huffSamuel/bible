class TranslationMetadata {
  final String name;
  final String abbreviation;

  const TranslationMetadata({
    required this.name,
    required this.abbreviation,
  });

  factory TranslationMetadata.fromJson(Map<String, dynamic> json) =>
      TranslationMetadata(
        name: json['name'] ?? json['title'],
        abbreviation: json['abbreviation'],
      );
}
