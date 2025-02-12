import 'package:freezed_annotation/freezed_annotation.dart';
part 'translation.freezed.dart';

@freezed
class Translation with _$Translation {
  const factory Translation({
    required String name,
    required String code,
  }) = _Translation;
}

// Languages dropdown
// GET /languages

// Translations page
// GET /languages/{id}/translations

// Select translation
// GET /languages/{id}/translations/{id}
