import 'package:objectbox/objectbox.dart';

import '../../../../common/data/entity.dart';

@Entity()
class MetaBible extends EquatableEntity {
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