
import 'package:objectbox/objectbox.dart';

@Entity()
class BibleVersion {
  @Id()
  final int id;
  final String abbreviation;
  final String title;

  const BibleVersion({
    required this.id,
    required this.abbreviation,
    required this.title,
  });
}
