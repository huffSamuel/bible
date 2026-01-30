import 'package:flutter/material.dart';

import '../data/verse_of_the_day_repository.dart';
import 'verse_of_the_day_background.dart';
import 'verse_of_the_day_view.dart';

class VerseOfTheDayCard extends StatelessWidget {
  const VerseOfTheDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final verse = VerseOfTheDayRepository().get();

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (c) => VerseOfTheDayView(),
          fullscreenDialog: true,
        ),
      ),
      child: Card(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            children: [
              VerseOfTheDayBackground(),
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verse of the day',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '${verse.reference} (${verse.translation})',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Spacer(),
                    Text(
                      verse.text,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Spacer(),
                    TextButton.icon(
                      icon: Icon(Icons.share),
                      label: Text(
                        'Share',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {},
                      style: ButtonStyle(
                        iconColor: WidgetStateProperty.all(Colors.white),
                        foregroundColor: WidgetStateProperty.all(Colors.white),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
