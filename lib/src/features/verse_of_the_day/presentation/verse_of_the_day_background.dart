import 'package:flutter/material.dart';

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

class VerseOfTheDayBackground extends StatelessWidget {
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const VerseOfTheDayBackground({
    super.key,
    this.fit = BoxFit.fitWidth,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final ebr = borderRadius ?? BorderRadius.all(Radius.circular(12));

    return Hero(
      tag: 'verse_of_the_day',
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
