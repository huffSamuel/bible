import 'package:bible/src/common/collection/zip.dart';
import 'package:flutter/widgets.dart';

class SeparatedRow extends StatelessWidget {
  final Widget Function(BuildContext context) separatorBuilder;
  final List<Widget> children;

  const SeparatedRow({
    super.key,
    required this.separatorBuilder,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveChildren = zip(
      children,
      List.generate(children.length, (i) => separatorBuilder(context)),
    );

    return Row(
      children: effectiveChildren,
    );
  }
}

class SeparatedBuilder extends StatelessWidget {
  final Widget Function(BuildContext, List<Widget>) builder;
  final List<Widget> children;
  final Widget Function(BuildContext) separatorBuilder;

  const SeparatedBuilder({
    super.key,
    required this.builder,
    required this.separatorBuilder,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final c = zip(
      children,
      List.generate(children.length, (i) => separatorBuilder(context)),
    );

    return builder(context, c);
  }
}
