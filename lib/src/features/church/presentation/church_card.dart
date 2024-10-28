import 'package:bible/src/features/nearby_churches/domain/nearby_church.dart';
import 'package:flutter/material.dart';

class ChurchCard extends StatelessWidget {
  final NearbyChurch church;

  const ChurchCard({super.key, required this.church});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: 150,
        minWidth: 150,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              border: Border.all(color: Colors.black),
              image: DecorationImage(
                image: AssetImage(
                  church.image.toString(),
                ),
              ),
            ),
            height: 100,
            width: 100,
          ),
          const SizedBox(height: 8),
          Text(
            church.name,
            textAlign: TextAlign.center,
          ),
          if (church.location?.name != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                church.location!.name,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(color: Colors.grey.shade600),
              ),
            )
        ],
      ),
    );
  }
}
