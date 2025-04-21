import 'package:bible/src/features/core/presentation/coming_soon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../data/current_streak.dart';

class ReadingStreakListTile extends ConsumerWidget {
  const ReadingStreakListTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentStreak = ref.watch(currentStreakProvider);

    return ListTile(
      title: ReadingStreakCounter(
        streak: currentStreak.count,
      ),
      trailing: IconTheme(
        data: Theme.of(context).iconTheme,
        child: Icon(Icons.chevron_right),
      ),
      onTap: () => showComingSoon(context),
    );
  }
}

class ReadingStreakCounter extends StatelessWidget {
  final int streak;

  const ReadingStreakCounter({
    super.key,
    required this.streak,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _ReadingStreakIcon(
              streakCount: streak,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  streak.toString(),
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
