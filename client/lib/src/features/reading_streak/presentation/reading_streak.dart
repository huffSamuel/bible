import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../domain/reading_streak.dart';

class ReadingStreakListTile extends StatelessWidget {
  const ReadingStreakListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: ReadingStreakCounter(),
      trailing: IconTheme(
        data: Theme.of(context).iconTheme,
        child: Icon(Icons.chevron_right),
      ),
    );
  }
}

class ReadingStreakCounter extends StatelessWidget {
  final readingStreak = ReadingStreak(
    count: 12,
  );

  ReadingStreakCounter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _ReadingStreakIcon(
              streakCount: readingStreak.count,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  readingStreak.count.toString(),
                  style: theme.displaySmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  'day streak',
                  style: theme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _ReadingStreakIcon extends StatelessWidget {
  final int streakCount;

  const _ReadingStreakIcon({
    super.key,
    required this.streakCount,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      LineAwesomeIcons.fire_alt_solid,
      size: 64,
      color: Colors.red,
    );
  }
}
