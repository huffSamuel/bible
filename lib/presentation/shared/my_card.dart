import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyCard extends StatelessWidget {
  final Widget? image;
  final Widget? title;
  final Widget? subtitle;
  final Widget? content;
  final List<Widget>? actions;

  const MyCard({
    super.key,
    this.title,
    this.subtitle,
    this.content,
    this.actions,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        constraints: BoxConstraints(
          minWidth: double.infinity,
          minHeight: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: 200,
                    minWidth: double.infinity,
                  ),
                  child: image!,
                ),
              ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null)
                    DefaultTextStyle(
                      style: Theme.of(context).textTheme.headlineSmall!,
                      child: title!,
                    ),
                  if (subtitle != null)
                    DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: const Color.fromARGB(255, 92, 92, 92),
                          ),
                      child: subtitle!,
                    ),
                  // if (content != null) DefaultTextStyle(
                  //     style: Theme.of(context).textTheme.bodyMedium!,
                  //     child: content!,
                  //   ),
                  if (actions != null) Row(children: actions!),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
