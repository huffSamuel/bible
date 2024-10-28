import 'package:bible/src/features/nearby_churches/domain/nearby_church.dart';

class NearbyChurchRepository {
  List<NearbyChurch> getAll() {
    return [
      NearbyChurch(
        image: Uri.parse('assets/images/pbcc.webp'),
        name: 'Powell Butte Christian Church',
        location: NearbyChurchLocation(name: 'Powell Butte, OR'),
      ),
      NearbyChurch(
        image: Uri.parse('assets/images/sr.jpeg'),
        name: 'Shiloh Ranch',
        location: NearbyChurchLocation(name: 'Powell Butte, OR'),
      ),
      NearbyChurch(
        image: Uri.parse('assets/images/hbc.png'),
        name: 'Highland Baptist Church',
        location: NearbyChurchLocation(name: 'Redmond, OR'),
      ),
      NearbyChurch(
        image: Uri.parse('assets/images/rcc.webp'),
        name: 'Redmond Christian Church',
        location: NearbyChurchLocation(name: 'Redmond, OR'),
      )
    ];
  }
}
