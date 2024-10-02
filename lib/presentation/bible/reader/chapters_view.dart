// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:provider/provider.dart';

// import '../../../package/usfm/usfm.dart';
// import '../../../package/usfm_flutter/book_style.dart';
// import 'reading_theme_provider.dart';

// class ChaptersView extends StatelessWidget {
//   final bool continuous;
//   final int currentChapter;
//   final String? book;
//   final List<Chapter<LazyParagraph>> chapters;

//   const ChaptersView({
//     super.key,
//     required this.book,
//     required this.chapters,
//     this.currentChapter = 0,
//     this.continuous = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (chapters.isEmpty) {
//       return SliverToBoxAdapter(child: Container());
//     }

//     final paragraphs =
//         chapters.map((x) => x.paragraphs).reduce((a, b) => [...a, ...b]);

//     return Consumer<ReadingThemeProvider>(
//       builder: (innerContext, theme, child) => MediaQuery(
//         data: MediaQueryData(
//           textScaler: theme.textScaler,
//         ),
//         child: AnimatedDefaultTextStyle(
//           style: Theme.of(innerContext).textTheme.bodyMedium!.copyWith(
//                 wordSpacing: 0.75,
//                 height: 1.55,
//                 fontSize: 16.0,
//                 fontFamily: theme.fontFamily,
//               ),
//           duration: Duration(milliseconds: 250),
//           child: child!,
//         ),
//       ),
//       child: SliverPadding(
//         padding: const EdgeInsets.symmetric(horizontal: 12.0),
//         sliver: SliverList(
//           delegate: ChapterBuilderDelegate(
//             book!,
//             chapters,
//           ),
//         ),
//       ),
//     );
//   }
// }

// int _kDefaultSemanticIndexCallback(Widget _, int localIndex) => localIndex;

// class ChapterBuilderDelegate extends SliverChildDelegate {
//   /// Creates a delegate that supplies children for slivers using the given
//   /// builder callback.
//   ///
//   /// The [builder], [addAutomaticKeepAlives], [addRepaintBoundaries],
//   /// [addSemanticIndexes], and [semanticIndexCallback] arguments must not be
//   /// null.
//   ///
//   /// If the order in which [builder] returns children ever changes, consider
//   /// providing a [findChildIndexCallback]. This allows the delegate to find the
//   /// new index for a child that was previously located at a different index to
//   /// attach the existing state to the [Widget] at its new location.
//   const ChapterBuilderDelegate(
//     this.book,
//     this.chapter, {
//     this.findChildIndexCallback,
//     this.addAutomaticKeepAlives = true,
//     this.addRepaintBoundaries = true,
//     this.addSemanticIndexes = true,
//     this.semanticIndexCallback = _kDefaultSemanticIndexCallback,
//     this.semanticIndexOffset = 0,
//   });

//   final String book;

//   final List<Chapter<LazyParagraph>> chapter;

//   final bool addAutomaticKeepAlives;

//   final bool addRepaintBoundaries;

//   final bool addSemanticIndexes;

//   final int semanticIndexOffset;

//   final SemanticIndexCallback semanticIndexCallback;

//   final ChildIndexGetter? findChildIndexCallback;

//   List<(String?, LazyParagraph?)> get _children => chapter
//       .map<List<(String?, LazyParagraph?)>>((x) => [
//             (null, null),
//             (x.number, null),
//             ...x.paragraphs.map((y) => (x.number, y)),
//           ])
//       .reduce((a, b) => [...a, ...b])
//       .toList();

//   @override
//   int? findIndexByKey(Key key) {
//     if (findChildIndexCallback == null) {
//       return null;
//     }
//     final Key childKey;
//     if (key is _SaltedValueKey) {
//       final _SaltedValueKey saltedValueKey = key;
//       childKey = saltedValueKey.value;
//     } else {
//       childKey = key;
//     }
//     return findChildIndexCallback!(childKey);
//   }

//   @override
//   @pragma('vm:notify-debugger-on-exception')
//   Widget? build(BuildContext context, int index) {
//     if (index < 0 || index >= _children.length) {
//       return null;
//     }

//     final d = _children[index];

//     Widget? child;

//     if (d.$2 != null) {
//       child = _Paragraph(paragraph: d.$2!);
//     } else if (d.$1 != null) {
//       child = Center(
//         child: _ChapterHeading(
//           label: d.$1!,
//         ),
//       );
//     } else {
//       child = _BookHeading(label: book);
//     }

//     final Key? key = child.key != null ? _SaltedValueKey(child.key!) : null;
//     if (addRepaintBoundaries) {
//       child = RepaintBoundary(child: child);
//     }
//     if (addSemanticIndexes) {
//       final int? semanticIndex = semanticIndexCallback(child, index);
//       if (semanticIndex != null) {
//         child = IndexedSemantics(
//             index: semanticIndex + semanticIndexOffset, child: child);
//       }
//     }
//     if (addAutomaticKeepAlives) {
//       child = AutomaticKeepAlive(child: _SelectionKeepAlive(child: child));
//     }
//     return KeyedSubtree(key: key, child: child);
//   }

//   @override
//   int? get estimatedChildCount => _children.length;

//   @override
//   bool shouldRebuild(covariant ChapterBuilderDelegate oldDelegate) => true;
// }

// class _SelectionKeepAlive extends StatefulWidget {
//   /// Creates a widget that listens to [KeepAliveNotification]s and maintains a
//   /// [KeepAlive] widget appropriately.
//   const _SelectionKeepAlive({
//     required this.child,
//   });

//   /// The widget below this widget in the tree.
//   ///
//   /// {@macro flutter.widgets.ProxyWidget.child}
//   final Widget child;

//   @override
//   State<_SelectionKeepAlive> createState() => _SelectionKeepAliveState();
// }

// class _SelectionKeepAliveState extends State<_SelectionKeepAlive>
//     with AutomaticKeepAliveClientMixin
//     implements SelectionRegistrar {
//   Set<Selectable>? _selectablesWithSelections;
//   Map<Selectable, VoidCallback>? _selectableAttachments;
//   SelectionRegistrar? _registrar;

//   @override
//   bool get wantKeepAlive => _wantKeepAlive;
//   bool _wantKeepAlive = false;
//   set wantKeepAlive(bool value) {
//     if (_wantKeepAlive != value) {
//       _wantKeepAlive = value;
//       updateKeepAlive();
//     }
//   }

//   VoidCallback listensTo(Selectable selectable) {
//     return () {
//       if (selectable.value.hasSelection) {
//         _updateSelectablesWithSelections(selectable, add: true);
//       } else {
//         _updateSelectablesWithSelections(selectable, add: false);
//       }
//     };
//   }

//   void _updateSelectablesWithSelections(Selectable selectable,
//       {required bool add}) {
//     if (add) {
//       assert(selectable.value.hasSelection);
//       _selectablesWithSelections ??= <Selectable>{};
//       _selectablesWithSelections!.add(selectable);
//     } else {
//       _selectablesWithSelections?.remove(selectable);
//     }
//     wantKeepAlive = _selectablesWithSelections?.isNotEmpty ?? false;
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final SelectionRegistrar? newRegistrar =
//         SelectionContainer.maybeOf(context);
//     if (_registrar != newRegistrar) {
//       if (_registrar != null) {
//         _selectableAttachments?.keys.forEach(_registrar!.remove);
//       }
//       _registrar = newRegistrar;
//       if (_registrar != null) {
//         _selectableAttachments?.keys.forEach(_registrar!.add);
//       }
//     }
//   }

//   @override
//   void add(Selectable selectable) {
//     final VoidCallback attachment = listensTo(selectable);
//     selectable.addListener(attachment);
//     _selectableAttachments ??= <Selectable, VoidCallback>{};
//     _selectableAttachments![selectable] = attachment;
//     _registrar!.add(selectable);
//     if (selectable.value.hasSelection) {
//       _updateSelectablesWithSelections(selectable, add: true);
//     }
//   }

//   @override
//   void remove(Selectable selectable) {
//     if (_selectableAttachments == null) {
//       return;
//     }
//     assert(_selectableAttachments!.containsKey(selectable));
//     final VoidCallback attachment = _selectableAttachments!.remove(selectable)!;
//     selectable.removeListener(attachment);
//     _registrar!.remove(selectable);
//     _updateSelectablesWithSelections(selectable, add: false);
//   }

//   @override
//   void dispose() {
//     if (_selectableAttachments != null) {
//       for (final Selectable selectable in _selectableAttachments!.keys) {
//         _registrar!.remove(selectable);
//         selectable.removeListener(_selectableAttachments![selectable]!);
//       }
//       _selectableAttachments = null;
//     }
//     _selectablesWithSelections = null;
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     if (_registrar == null) {
//       return widget.child;
//     }
//     return SelectionRegistrarScope(
//       registrar: this,
//       child: widget.child,
//     );
//   }
// }

// class _SaltedValueKey extends ValueKey<Key> {
//   const _SaltedValueKey(super.value);
// }

// class _Paragraph extends StatelessWidget {
//   final usfmTheme = const BookStyleData();

//   final LazyParagraph paragraph;

//   const _Paragraph({
//     super.key,
//     required this.paragraph,
//   });

//   InlineSpan _createSpan(Span s) {
//     final t = usfmTheme.forMarker(s.marker);

//     return TextSpan(
//       text: s.string,
//       style: TextStyle(
//         color: t?.color,
//         decoration: t?.decoration,
//         fontStyle: t?.fontStyle,
//       ),
//       children: s.children?.map((x) => _createSpan(x)).toList(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     List<InlineSpan> children = [];

//     for (int i = 0; i < paragraph.lines.length; ++i) {
//       final verse = parseVerse(paragraph.lines[i]);

//       if (paragraph.marker == 'p') {
//         children.add(
//           TextSpan(
//             text: '${verse.number} ',
//             style: TextStyle(
//               color: Colors.grey[600],
//               fontFeatures: const [
//                 FontFeature.superscripts(),
//               ],
//             ),
//           ),
//         );
//       } else {
//         children.add(
//           TextSpan(
//             text: '${verse.number} ',
//           ),
//         );
//       }

//       children.add(
//         TextSpan(
//           children: [
//             ...verse.spans.map((v) => _createSpan(v)),
//             const TextSpan(text: ' '),
//           ],
//         ),
//       );
//     }

//     final theme = usfmTheme.forMarker(paragraph.marker);

//     var insets = const EdgeInsets.all(8);

//     if (theme?.edgeInsets != null) {
//       insets = insets + theme!.edgeInsets!;
//     }

//     return Padding(
//       padding: insets,
//       child: Text.rich(
//         TextSpan(
//           children: children,
//           style: TextStyle(
//             fontStyle: theme?.fontStyle,
//           ),
//         ),
//         textAlign: theme?.textAlign,
//       ),
//     );
//   }
// }

// class _BookHeading extends StatelessWidget {
//   final String label;

//   const _BookHeading({super.key, required this.label});

//   @override
//   Widget build(BuildContext context) => Center(
//     child: Text(
//           label.trim(),
//           style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                 fontFamily: DefaultTextStyle.of(context).style.fontFamily,
//                 color: const Color.fromARGB(255, 104, 103, 103),
//                 fontWeight: FontWeight.w600,
//               ),
//         ),
//   );
// }

// class _ChapterHeading extends StatelessWidget {
//   final String label;

//   const _ChapterHeading({super.key, required this.label});

//   @override
//   Widget build(BuildContext context) => Text(
//         label,
//         style: Theme.of(context).textTheme.displayMedium!.copyWith(
//               fontFamily: DefaultTextStyle.of(context).style.fontFamily,
//             ),
//       );
// }
