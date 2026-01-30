import 'package:flutter/widgets.dart';

class PlaceholderScrollable extends StatelessWidget {
  const PlaceholderScrollable({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemBuilder: (context, index) => Text(index.toString()),
      itemCount: 1000,
    );
  }
}
