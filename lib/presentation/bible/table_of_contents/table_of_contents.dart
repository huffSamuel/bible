import 'package:bible/presentation/bible/table_of_contents/filtered_books_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'book_select_view.dart';
import 'books_provider.dart';

class TableOfContents extends StatefulWidget {
  const TableOfContents({super.key});

  @override
  State<TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<TableOfContents> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final books = context.watch<FilteredBooksProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (s) => books.setFilter(s),
        ),
      ),
      body: BookSelectView(
        books: books.books,
      ),
    );
  }
}
