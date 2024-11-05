
import 'package:provider/provider.dart';

final selectBookChapterProvider = Provider(
  create: (_) => SelectBookChapterProvider(),
);

class SelectBookChapterProvider {
  String? selectedBookId;
  int? selectedChapter;

  void selectBook(String id) {
    selectedBookId = id;
  }

  void selectChapter(int index) {
    selectedChapter = index;
  }
}