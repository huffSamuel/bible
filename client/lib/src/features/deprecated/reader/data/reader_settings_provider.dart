import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../domain/reader_settings.dart';
import '../domain/reader_text_theme.dart';
import 'reader_settings_repository.dart';

const _scaleStep = 0.05;

ChangeNotifierProvider<ReaderSettingsProvider> readerSettingsProvider(
  ReaderSettingsRepository repository,
) {
  return ChangeNotifierProvider(
    create: (c) => ReaderSettingsProvider(repository),
  );
}

const _maxScale = 2.0;
const _minScale = 0.75;

class ReaderSettingsProvider with ChangeNotifier {
  final ReaderSettingsRepository repository;

  ReaderSettingsProvider(this.repository) {
    _settings = repository.get();
  }

  late ReaderSettings _settings;

  double get scale => _settings.scale;

  ReaderTextTheme get textTheme => switch (_settings.fontFamily) {
        'Montserrat' => ReaderTextTheme.montserrat(),
        'OpenDyslexic' => ReaderTextTheme.openDyslexic(),
        'Arvo' => ReaderTextTheme.arvo(),
        _ => ReaderTextTheme(fontFamily: _settings.fontFamily)
      };

  List<String> fontFamilies = ['Montserrat', 'OpenDyslexic', 'Arvo'];

  void setFontFamily(String family) {
    _settings = _settings.copyWith(
      fontFamily: family,
    );
    repository.set(_settings);

    notifyListeners();
  }

  void scaleUp() => _applyScale(scale + _scaleStep);

  void scaleDown() => _applyScale(scale - _scaleStep);

  void _applyScale(double scale) {
    _settings = _settings.copyWith(
      scale: scale.clamp(_minScale, _maxScale),
    );

    repository.set(_settings);
    notifyListeners();
  }
}
