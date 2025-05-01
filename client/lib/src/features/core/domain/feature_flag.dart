import 'package:objectbox/objectbox.dart';

@Entity()
class FeatureFlag {
  @Id()
  int id;

  String name;
  String description;
  bool enabled;
  String? segment;

  FeatureFlag({
    this.id = 0,
    required this.name,
    required this.description,
    required this.enabled,
    this.segment,
  });

  FeatureFlag copyWith({
    bool? enabled,
  }) =>
      FeatureFlag(
        id: id,
        name: name,
        description: description,
        enabled: enabled ?? this.enabled,
        segment: segment,
      );
}
