import 'package:bible/src/features/church/presentation/church_card.dart';
import 'package:bible/src/features/nearby_churches/data/nearby_church.dart';
import 'package:flutter/material.dart';

class NearbyChurchView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Churches Nearby',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Container(
            height: 175,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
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
                )
              ].map((x) => ChurchCard(church: x)).toList(),
            ),
          )
        ],
      ),
    );
  }
}
