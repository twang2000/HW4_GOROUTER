import 'package:flutter/material.dart';

import '../data/book_repository.dart';
import '../routes/route_name.dart';
import 'books_page.dart';

class ByTitlePage extends StatelessWidget {
  const ByTitlePage({super.key});

  @override
  Widget build(BuildContext context) {
    final books = BookRepository().sortedByTitle();
    return BooksPage(
      heading: 'Sorted by Title',
      books: books,
      detailRouteName: RouteName.byTitleDetail,
    );
  }
}
