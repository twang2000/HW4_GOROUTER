import 'package:flutter/material.dart';

import '../data/book_repository.dart';
import '../routes/route_name.dart';
import 'books_page.dart';

class ByAuthorPage extends StatelessWidget {
  const ByAuthorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final books = BookRepository().sortedByAuthor();
    return BooksPage(
      heading: 'Sorted by Author',
      books: books,
      detailRouteName: RouteName.byAuthorDetail,
    );
  }
}
