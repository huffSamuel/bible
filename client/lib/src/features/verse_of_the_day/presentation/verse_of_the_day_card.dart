import 'package:flutter/material.dart';

import '../../core/presentation/coming_soon.dart';
import '../domain/verse_of_the_day.dart';

class VerseOfTheDayCard extends StatelessWidget {
  const VerseOfTheDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final votd = VerseOfTheDay(
      reference: 'Hebrews 13:6',
      translation: 'ESV',
      text:
          'So we may confidently say "The LORD is my helper, what can man do to me?"',
    );

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => _VerseOfTheDayView(
            votd: votd,
          ),
          fullscreenDialog: true,
        ),
      ),
      child: Card(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            children: [
              _Background(),
              _VerseOfTheDayText(votd: votd),
            ],
          ),
        ),
      ),
    );
  }
}

class _VerseOfTheDayText extends StatelessWidget {
  final VerseOfTheDay votd;

  const _VerseOfTheDayText({
    super.key,
    required this.votd,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'verse_of_the_day_text',
      flightShuttleBuilder: _flightShuttleBuilder,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${votd.reference} (${votd.translation})',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              votd.text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  icon: Icon(Icons.favorite_outline),
                  label: Text('favorite'),
                  onPressed: () => showComingSoon(context),
                  style: ButtonStyle(
                    iconColor: WidgetStateProperty.all(Colors.white),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                  ),
                ),
                TextButton.icon(
                  icon: Icon(Icons.share),
                  label: Text(
                    'Share',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onPressed: () => showComingSoon(context),
                  style: ButtonStyle(
                    iconColor: WidgetStateProperty.all(Colors.white),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                  ),
                ),
                TextButton.icon(
                  icon: Icon(Icons.my_library_books_outlined),
                  label: Text('Read'),
                  onPressed: () => showComingSoon(context),
                  style: ButtonStyle(
                    iconColor: WidgetStateProperty.all(Colors.white),
                    foregroundColor: WidgetStateProperty.all(Colors.white),
                  ),
                ),
              ],
            )
            // buttons for read, share, save
          ],
        ),
      ),
    );
  }
}

Widget _flightShuttleBuilder(
  BuildContext flightContext,
  Animation<double> animation,
  HeroFlightDirection flightDirection,
  BuildContext fromHeroContext,
  BuildContext toHeroContext,
) {
  return DefaultTextStyle(
    style: DefaultTextStyle.of(toHeroContext).style,
    child: toHeroContext.widget,
  );
}

class _Background extends StatelessWidget {
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const _Background({super.key, this.fit = BoxFit.cover, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    final ebr = borderRadius ?? BorderRadius.all(Radius.circular(12));

    return Hero(
      tag: 'verse_of_the_day_background',
      flightShuttleBuilder: _flightShuttleBuilder,
      child: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: ebr,
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black54,
              BlendMode.darken,
            ),
            child: Image.asset(
              'assets/images/mountains.jpg',
              fit: fit,
            ),
          ),
        ),
      ),
    );
  }
}

class _VerseOfTheDayView extends StatelessWidget {
  final VerseOfTheDay votd;

  const _VerseOfTheDayView({super.key, required this.votd});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _Background(
            borderRadius: BorderRadius.zero,
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 8.0),
                IconButton(
                  icon: Icon(Icons.close),
                  color: Colors.white,
                  onPressed: Navigator.of(context).pop,
                ),
                Expanded(
                  child: _VerseOfTheDayText(votd: votd),
                ),
                const SizedBox(height: 12.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
