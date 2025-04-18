import 'package:bible/src/features/core/domain/book.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class BibleEntity {
  @Id()
  int id;

  String abbreviation;
  String language;
  String title;

  final books = ToMany<BookEntity>();

  BibleEntity({
    this.id = 0,
    required this.abbreviation,
    required this.title,
    required this.language,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BibleEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => runtimeType.hashCode ^ id.hashCode;
}
