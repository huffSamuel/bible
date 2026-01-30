import 'package:flutter/material.dart';

import '../../../../core/extensions/build_context_extension.dart';

class AdvertiseReadingPlanCard extends StatelessWidget {
  const AdvertiseReadingPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reading Plan',
              style: context.textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
                'You don\'t have a reading plan yet. Look at our plan catalog and find one today!'),
            Align(
              alignment: Alignment.bottomRight,
              child: TextButton.icon(
                iconAlignment: IconAlignment.end,
                onPressed: () {},
                label: Text(
                  'Explore Plans',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                  ),
                ),
                icon: Icon(
                  Icons.chevron_right,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
