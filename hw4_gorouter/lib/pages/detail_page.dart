import 'package:flutter/material.dart';

import '../models/book.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({required this.book, super.key});

  final Book? book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              book?.title ?? 'Detail of the Book',
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 8),
            Text(book?.author ?? '', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
            Text(
              book?.description ?? 'Detail of the Book',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
