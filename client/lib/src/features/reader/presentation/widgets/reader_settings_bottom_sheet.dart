import 'package:flutter/material.dart';

class ReaderSettingsBottomSheet extends StatelessWidget {
  const ReaderSettingsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          ListTile(title: Text('Font')),
          Row(
            children: [
              SizedBox(width: 16),
              FilledButton.tonal(
                child: Icon(Icons.text_decrease_rounded),
                onPressed: () {},
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: _firstButtonShape,
                ),
              ),
              SizedBox(width: 1),
              FilledButton.tonal(
                child: Icon(Icons.text_increase_rounded),
                onPressed: () {},
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: _endButtonShape,
                ),
              ),
            ],
          ),
          ListTile(title: Text('Theme')),
          Container(height: 25, width: double.infinity, color: Colors.red),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: FilledButton.tonalIcon(
                onPressed: () => {},
                icon: Icon(Icons.chevron_right_rounded),
                iconAlignment: IconAlignment.end,
                label: Text('More Settings'),
              ),
            ),
          ),
        ],
      ),
    );
  }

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
}
