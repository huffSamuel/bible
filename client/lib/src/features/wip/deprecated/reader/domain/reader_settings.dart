class ReaderSettings {
  final String fontFamily;
  final double scale;
  final String styleName;

  ReaderSettings({
    this.fontFamily = 'Montserrat',
    this.scale = 1.0,
    this.styleName = 'montserrat',
  });

  factory ReaderSettings.fromJson(Map<String, dynamic> json) {
    return ReaderSettings(
      fontFamily: json['fontFamily'] as String,
      scale: json['scale'] as double,
      styleName: json['styleName'] as String,
    );
  }

  ReaderSettings copyWith({
    String? fontFamily,
    double? scale,
    String? styleName,
  }) {
    return ReaderSettings(
      fontFamily: fontFamily ?? this.fontFamily,
      scale: scale ?? this.scale,
      styleName: styleName ?? this.styleName,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontFamily': fontFamily,
      'scale': scale,
      'styleName': styleName,
    };
  }
}
