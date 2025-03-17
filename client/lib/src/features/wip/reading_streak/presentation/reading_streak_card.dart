import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../../../../extensions/build_context_extension.dart';
import '../data/reading_streak_repository.dart';
import '../domain/reading_day.dart';

class ReadingStreakCard extends StatelessWidget {
  const ReadingStreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    final streak = ReadingStreakRepository().get();
    final theme = context.textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  LineAwesomeIcons.fire_alt_solid,
                  size: 64,
                  color: Colors.red,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      streak.consecutiveDays.toString(),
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
            SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    streak.currentWeek.map((x) => ReadingStreakDay(x)).toList(),
              ),
            ),
            SizedBox(height: 8)
          ],
        ),
      ),
    );
  }
}

enum ReadingDayState {
  future,
  success,
  fail,
}

class ReadingStreakDay extends StatelessWidget {
  final ReadingDay data;

  const ReadingStreakDay(
    this.data, {
    super.key,
  });

  Widget get _unchecked => Icon(
        Icons.circle_outlined,
        color: Colors.grey[600],
      );

  Widget get _checked => Icon(
        Icons.check_circle_rounded,
        color: Colors.green,
      );

  Widget get _missed => Transform.rotate(
        angle: 0.25 * math.pi,
        child: Icon(
          Icons.add_circle_outline,
          color: const Color.fromARGB(255, 183, 46, 36),
        ),
      );

  @override
  Widget build(BuildContext context) {
    Widget check;

    if (data.isFuture) {
      check = _unchecked;
    } else if (data.isRead) {
      check = _checked;
    } else {
      check = _missed;
    }

    return Column(
      children: [
        check,
        const SizedBox(height: 4),
        DefaultTextStyle(
          style: TextStyle(
            color: Colors.grey[600],
          ),
          child: Text(data.abbreviation),
        ),
      ],
    );
  }
}
