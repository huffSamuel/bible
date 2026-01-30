import 'package:flutter/material.dart';

import '../../../../core/extensions/build_context_extension.dart';
import '../../presentation/church_card.dart';
import '../data/nearby_church_repository.dart';

class NearbyChurchView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var churches = NearbyChurchRepository().getAll();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            'Churches Nearby',
            style: context.textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 175,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: churches.map((x) => ChurchCard(church: x)).toList(),
          ),
        )
      ],
    );
  }
}
