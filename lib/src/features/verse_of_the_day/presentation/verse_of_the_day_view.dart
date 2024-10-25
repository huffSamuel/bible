import 'package:flutter/material.dart';

import '../data/verse_of_the_day_repository.dart';
import 'verse_of_the_day_background.dart';

const animateInDuration = Duration(milliseconds: 500);

class VerseOfTheDayView extends StatefulWidget {
  const VerseOfTheDayView({super.key});

  @override
  State<VerseOfTheDayView> createState() => _VerseOfTheDayViewState();
}

class _VerseOfTheDayViewState extends State<VerseOfTheDayView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: animateInDuration,
      vsync: this,
    );

    _playAnimation();
  }

  Future<void> _playAnimation() async {
    try {
      await _controller.forward().orCancel;
    } on TickerCanceled {
      // The animation got canceled, probably because it was disposed of.
    }
  }

  @override
  Widget build(BuildContext context) {
    final verse = VerseOfTheDayRepository().get();
    final mq = MediaQuery.of(context);

    return Scaffold(
      body: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Stack(
          children: [
            VerseOfTheDayBackground(
              fit: BoxFit.cover,
              borderRadius: BorderRadius.zero,
            ),
            _StaggeredAnimation(
              controller: _controller,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 8.0,
                  right: 8.0,
                  top: mq.padding.top + 12.0,
                  bottom: mq.padding.bottom + 8.0,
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
            ),
          ],
        ),
      ),
    );
  }
}

class _StaggeredAnimation extends StatelessWidget {
  final Widget child;
  final AnimationController controller;
  final Animation<double> opacity;
  final Animation<double> scale;

  _StaggeredAnimation({
    super.key,
    required this.controller,
    required this.child,
  })  : opacity = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(
              0.0,
              1,
              curve: Curves.easeIn,
            ),
          ),
        ),
        scale = Tween<double>(begin: 0.75, end: 1.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(
              0.0,
              0.25,
              curve: Curves.easeIn,
            ),
          ),
        );

  Widget _buildAnimation(BuildContext context, Widget? child) {
    return ScaleTransition(
      scale: scale,
      child: Opacity(
        opacity: opacity.value,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      builder: _buildAnimation,
      animation: controller,
      child: child,
    );
  }
}
