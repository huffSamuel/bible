import 'package:bible/data/features/feature.dart';

class FeatureService {
  final List<Feature> features = [
    Feature(
      name: FeatureFlag.multiViewTableOfContents,
      enabled: true,
    )
  ];
}
