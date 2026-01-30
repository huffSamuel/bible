class BibleRepository {
  final downloaded = [
    DownloadedBible(name: 'American Standard Version', abbreviation: 'asv'),
    DownloadedBible(
      name: 'King James Version',
      abbreviation: 'kjv',
      source: Source.assets,
      isActive: true,
    ),
    DownloadedBible(
      name: 'Berean Standard Bible',
      abbreviation: 'bsb',
      source: Source.assets,
    ),
    DownloadedBible(
      name: 'King James Version + Apocrypha',
      abbreviation: 'kjva',
    ),
  ];

  void setActive(String abbreviation) {
    for (var b in downloaded) {
      b.isActive = b.abbreviation == abbreviation;
    }
  }

  List<DownloadedBible> getDownloaded() {
    return downloaded..sort((a, b) => a.abbreviation.compareTo(b.abbreviation));
  }

  List<AvailableBible> getAvailable() {
    return [
      AvailableBible(
        name: 'New International Version',
        abbreviation: 'NIV',
        size: 6.7 * 1024 * 1024,
      ),
      AvailableBible(
        name: 'English Standard Version',
        abbreviation: 'ESV',
        size: 13.4 * 1024 * 1024,
      ),
      AvailableBible(
        name: 'Amplified Bible',
        abbreviation: 'AMP',
        size: 20 * 1024 * 1024,
      ),
      AvailableBible(
        name: 'Contemporary English Version',
        abbreviation: 'CEV',
        size: 14 * 1024 * 1024,
      ),
      AvailableBible(
        name: 'Free Bible Version',
        abbreviation: 'FBV',
        size: 16 * 1024 * 1024,
      ),
    ]..sort((a, b) => a.abbreviation.compareTo(b.abbreviation));
  }
}

enum Source { assets, online }

class DownloadedBible {
   String name;
   String abbreviation;
   Source source;
   bool isActive;

  DownloadedBible({
    required this.name,
    required this.abbreviation,
    this.isActive = false,
    this.source = Source.online,
  });
}

class AvailableBible {
  final String name;
  final String abbreviation;
  final double size;

  AvailableBible({
    required this.name,
    required this.abbreviation,
    required this.size,
  });
}
