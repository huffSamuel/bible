import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/common/data/bible_repository.dart';

part 'downloaded_bibles.g.dart';

@Riverpod()
class DownloadedBibles extends _$DownloadedBibles{
  final repo = BibleRepository();

  @override
  List<DownloadedBible> build() {
    return repo.getDownloaded();
  }

  void delete(String abbreviation) {
    final s = [...state];
    s.removeWhere((b) => b.abbreviation == abbreviation);
    
    state = s;
  }
}