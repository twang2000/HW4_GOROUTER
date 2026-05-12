import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/book.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({
    required this.heading,
    required this.books,
    required this.detailRouteName,
    super.key,
  });

  final String heading;
  final List<Book> books;
  final String detailRouteName;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Container(
            height: 64,
            alignment: Alignment.center,
            color: const Color(0xFFFEF7FF),
            child: const Text('Books', style: TextStyle(fontSize: 28)),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(heading, style: const TextStyle(fontSize: 32)),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.separated(
                      itemCount: books.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return Material(
                          color: const Color(0xFFFEF7FF),
                          child: InkWell(
                            key: Key('book_tile_$index'),
                            onTap: () =>
                                context.goNamed(detailRouteName, extra: book),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    book.title,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                  Text(
                                    book.author,
                                    style: const TextStyle(fontSize: 18),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
