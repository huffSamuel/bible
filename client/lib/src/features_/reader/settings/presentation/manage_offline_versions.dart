// import 'package:flutter/material.dart';

// import '../../../../common/ioc.dart';
// import '../../../../common/service/file_system_service.dart';
// import '../../../../common/utils/humanize.dart';
// import '../../../core/data/bible.dart';
// import '../../data/bible_repository.dart';

// class ManageDownloadsView extends StatelessWidget {
//   final _repo = ioc<LocalBibleRepository>();

//   ManageDownloadsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Manage Downloads')),
//       body: ListView(
//         children: _repo
//             .getAll()
//             .map((x) => _OfflineVersionListTile(bible: x))
//             .toList(),
//       ),
//     );
//   }
// }

// class _OfflineVersionListTile extends StatelessWidget {
//   final _svc = ioc<FileSystemService>();

//   final Bible bible;

//   _OfflineVersionListTile({required this.bible});

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: FutureBuilder(
//         future: _svc.getDirectory(bible.abbreviation),
//         builder: (_, snapshot) {
//           if (snapshot.hasData) {
//             return RichText(
//               text: TextSpan(
//                 style: Theme.of(context).textTheme.bodyLarge,
//                 text: bible.abbreviation.toUpperCase(),
//                 children: [
//                   TextSpan(
//                     style: TextStyle(color: Colors.grey[600]),
//                     text: ' (${humanizeBytes(snapshot.data!)})',
//                   ),
//                 ],
//               ),
//             );
//           }

//           return SizedBox();
//         },
//       ),
//       subtitle: Text(bible.title, style: TextStyle(fontSize: 12)),
//       trailing: bible.abbreviation == 'kjv'
//           ? null
//           : TextButton.icon(
//               style: TextButton.styleFrom(
//                 foregroundColor: Theme.of(context).colorScheme.error,
//               ),
//               iconAlignment: IconAlignment.end,
//               label: Text('Remove'),
//               icon: Icon(Icons.close),
//               onPressed: () => {},

//               // onPressed: () => showComingSoon(context),
//             ),
//     );
//   }
// }
