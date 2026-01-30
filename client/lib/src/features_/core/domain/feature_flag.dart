import 'package:objectbox/objectbox.dart';

@Entity()
class Setting {
  @Id()
  int id;

  String name;
  bool enabled;

  Setting({
    this.id = 0,
    required this.name,
    required this.enabled,
  });

  Setting copyWith({
    bool? enabled,
  }) =>
      Setting(
        id: id,
        name: name,
        enabled: enabled ?? this.enabled,
      );
}
