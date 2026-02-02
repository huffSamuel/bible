import 'package:freezed_annotation/freezed_annotation.dart';

part 'chapter.freezed.dart';
part 'chapter.g.dart';

@freezed
abstract class Chapter with _$Chapter {
  const Chapter._();

  const factory Chapter({
    required String name,
    required int verses,
  }) = _Chapter;

    factory Chapter.fromJson(Map<String, dynamic> json) => _$ChapterFromJson(json);

}