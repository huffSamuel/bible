class FeatureFlag {
  static String multiViewTableOfContents = 'multiViewTableOfContents';
}

class Feature {
  final String name;
  final bool enabled;

  Feature({
    required this.name,
    required this.enabled,
  });
}
