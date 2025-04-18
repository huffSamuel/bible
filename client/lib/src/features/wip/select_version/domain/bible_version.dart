import 'package:objectbox/objectbox.dart';

@Entity()
class MetaBible  {
  @Id(assignable: true)
  int id;
  String abbreviation;
  String language;
  String title;

  MetaBible({
    required this.id,
    required this.abbreviation,
    required this.title,
    this.language = 'en',
  });
}