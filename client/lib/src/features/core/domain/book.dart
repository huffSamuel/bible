import 'package:objectbox/objectbox.dart';

@Entity()
class BookEntity {
  @Id()
  int id;
  List<int> chapters;
  String abbreviation;
  String name;

  BookEntity({
    this.id = 0,
    required this.chapters,
    required this.abbreviation,
    required this.name,
  });
}