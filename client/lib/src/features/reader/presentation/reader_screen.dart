import 'package:bible/src/core/extensions/build_context_extension.dart';
import 'package:bible/src/features/reader/presentation/select_location_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/reader_text.dart';
import 'widgets/reader.dart';
import 'widgets/reader_header.dart';
import 'widgets/reader_navigation_bar.dart';

class ReaderScreen extends ConsumerStatefulWidget {
  final ScrollController? scrollController;

  const ReaderScreen({super.key, this.scrollController});

  @override
  ConsumerState<ReaderScreen> createState() => _ReaderViewState();
}

class _ReaderViewState extends ConsumerState<ReaderScreen>
    with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;
  ProviderSubscription<AsyncValue<String?>>? _readerTextSubscription;

  @override
  bool get wantKeepAlive => ref.read(readerTextProvider).hasValue;

  @override
  void initState() {
    _readerTextSubscription = ref.listenManual(
      readerTextProvider,
      _onReaderTextChanged,
    );

    _scrollController = widget.scrollController ?? ScrollController();

    super.initState();
  }

  @override
  dispose() {
    _readerTextSubscription?.close();

    super.dispose();
  }

  void _onReaderTextChanged(AsyncValue<String?>? _, AsyncValue<String?>? __) {
    _scrollController.animateTo(
      0,
      duration: Duration(milliseconds: 125),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Stack(
      children: [
        Container(
          color: Theme.of(context).colorScheme.surface,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              ReaderHeader(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(left: 8.0, right: 8.0),
                  child: const Reader(),
                ),
              ),
              // PlaceholderScrollable(),
              // TODO: Add attribution/copyright
              SliverPadding(padding: const EdgeInsets.only(bottom: 48.0)),
            ],
          ),
        ),
        Align(alignment: Alignment.bottomCenter, child: ReaderNavigationBar()),
      ],
    );
  }
}
