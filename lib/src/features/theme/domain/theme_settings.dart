class ThemeSettings {
  final int readerThemeId;

  ThemeSettings({this.readerThemeId = 1});

  factory ThemeSettings.fromJson(Map<String, dynamic> json) {
    return ThemeSettings(readerThemeId: json['readerThemeId'] as int);
  }

  ThemeSettings copyWith({int? readerThemeId}) {
    return ThemeSettings(
      readerThemeId: readerThemeId ?? this.readerThemeId,
    );
  }

  Map<String, dynamic> toJson() {
    return {'readerThemeId': readerThemeId};
  }
}
