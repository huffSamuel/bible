import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/reader_text.dart';
import 'widgets/reader.dart';
import 'widgets/reader_header.dart';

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

    return Container(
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
          // TODO: Add attribution/copyright
          SliverPadding(padding: const EdgeInsets.only(bottom: 48.0)),
        ],
      ),
    );
  }
}
