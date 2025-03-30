import 'package:flutter/material.dart';

import '../../reading_streak/presentation/reading_streak.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Salt + Light'),
          actions: [
            IconButton(
              icon: Icon(Icons.account_circle_outlined),
              onPressed: () {},
            )
          ],
        ),
        SliverToBoxAdapter(child: ReadingStreakListTile()),
        SliverToBoxAdapter(
            child: ListTile(
          title: Text('foo'),
          trailing: Icon(Icons.chevron_right),
        )),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              List.generate(100, (x) => ListTile(title: Text(x.toString())))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
