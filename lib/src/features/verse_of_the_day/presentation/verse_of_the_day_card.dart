import 'package:flutter/material.dart';

import '../data/verse_of_the_day_repository.dart';

class VerseOfTheDayCard extends StatelessWidget {
  const VerseOfTheDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final verse = VerseOfTheDayRepository().get();

    return Card(
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          padding: const EdgeInsets.all(12.0),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            image: DecorationImage(
              image: AssetImage('assets/images/aspen.jpg'),
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
              colorFilter: ColorFilter.mode(
                Colors.black54,
                BlendMode.darken,
              ),
            ),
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
                verse.reference,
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
      ),
    );
  }
}
