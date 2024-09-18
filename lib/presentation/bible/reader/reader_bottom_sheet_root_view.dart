import 'reader_theme.dart';
import 'reading_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReaderBottomSheetRootView extends StatelessWidget {
  final VoidCallback openFontTab;
  final VoidCallback openThemeTab;

  const ReaderBottomSheetRootView({
    super.key,
    required this.openFontTab,
    required this.openThemeTab,
  });

  OutlinedBorder get _firstButtonShape => const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
      );

  OutlinedBorder get _endButtonShape => const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHigh,
                    padding: EdgeInsets.zero,
                    shape: _firstButtonShape,
                  ),
                  child: const Icon(Icons.text_decrease),
                  onPressed: () {
                    context.read<ReadingThemeProvider>().scaleDown();
                  },
                ),
              ),
              const SizedBox(width: 2),
              Expanded(
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHigh,
                    padding: EdgeInsets.zero,
                    shape: _endButtonShape,
                  ),
                  onPressed: () {
                    context.read<ReadingThemeProvider>().scaleUp();
                  },
                  child: const Icon(Icons.text_increase),
                ),
              ),
            ],
          ),
        ),
        Consumer<ReadingThemeProvider>(
          builder: (context, theme, child) => ListTile(
            title: const Text('Font'),
            subtitle: Text(theme.fontFamily),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => openFontTab(),
          ),
        ),
        ListTile(
          title: const Text('Color Scheme'),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => openThemeTab(),
        ),
        Spacer(),
        Align(
          alignment: Alignment.bottomRight,
          child: FilledButton.tonalIcon(
            onPressed: () {},
            icon: Icon(Icons.chevron_right),
            iconAlignment: IconAlignment.end,
            label: Text('More Settings'),
          ),
        ),
      ],
    );
  }
}

class ReaderThemePreview extends StatelessWidget {
  final ReaderTheme theme;

  const ReaderThemePreview({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.transparent,
        border: Border.all(color: Colors.black, width: 1),
      ),
      height: 42, 
      width: 42,
      child: GestureDetector(
        onTap: () => context.read<ReadingThemeProvider>().setTheme(theme),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.fontColor,
              ),
              height: 42,
              width: 42,
            ),
            ClipPath(
              clipper: HalfCircleClipper(),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.paperColor,
                ),
                height: 42,
                width: 42,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width, 0.0);
    path.lineTo(size.width, size.height);
    path.lineTo(0.0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
