import 'package:flutter/material.dart';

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
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              'The One Year Bible',
              style: Theme.of(context).textTheme.labelSmall,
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
