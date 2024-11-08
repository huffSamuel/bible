class MultivariateFeatureFlag {
  final String value;
  final String name;

  MultivariateFeatureFlag({required this.value, required this.name});
}

class ToggleFeatureFlag {
  final bool value;
  final String name;

  ToggleFeatureFlag({required this.value, required this.name});
}