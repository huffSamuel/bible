class NearbyChurch {
  final String name;
  final Uri image;
  final NearbyChurchLocation? location;

  NearbyChurch({
    required this.name,
    required this.image,
    this.location,
  });
}

class NearbyChurchLocation {
  final String name;
  final dynamic coords;

  NearbyChurchLocation({required this.name, this.coords});
}
