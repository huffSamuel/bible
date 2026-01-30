import 'package:flutter/material.dart';

import '../../../../core/extensions/build_context_extension.dart';

class ActiveReadingPlanCard extends StatelessWidget {
  const ActiveReadingPlanCard({super.key});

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
            Text(
              'The One Year Bible',
              style: context.textTheme.labelSmall,
            ),
            ListTile(
              leading: Icon(Icons.check_circle),
              title: Text('Hebrews 11'),
            ),
            ListTile(
              leading: Icon(Icons.check_circle),
              title: Text('Hebrews 12'),
            ),
            ListTile(
              leading: Icon(Icons.circle_outlined),
              title: Text('Hebrews 13'),
            )
          ],
        ),
      ),
    );
  }
}
