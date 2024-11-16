abstract class EquatableEntity {
  int id = 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquatableEntity && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => runtimeType.hashCode ^ id.hashCode;
}
