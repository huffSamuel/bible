import 'package:objectbox/objectbox.dart';

import '../../../common/data/entity.dart';

@Entity()
class BibleVersion extends EquatableEntity {
  @Id(assignable: true)
  int id;
  String abbreviation;
  String title;

  BibleVersion({
    required this.id,
    required this.abbreviation,
    required this.title,
  });
}
