import 'package:objectbox/objectbox.dart';

@Entity()
class SettingsOption {
  @Id()
  int id;

  String name;
  bool enabled;

  SettingsOption({
    this.id = 0,
    required this.name,
    required this.enabled,
  });

  SettingsOption copyWith({
    bool? enabled,
  }) =>
      SettingsOption(
        id: id,
        name: name,
        enabled: enabled ?? this.enabled,
      );
}
