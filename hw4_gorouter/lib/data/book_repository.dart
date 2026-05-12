import '../models/book.dart';

class BookRepository {
  static const List<Book> _books = <Book>[
    Book(
      title: 'Da Vinci Code',
      author: 'Dan Brown',
      description: 'Detail of the Book',
    ),
    Book(
      title: 'The Hobbit',
      author: 'J. R. R. Tolkien',
      description: 'Detail of the Book',
    ),
    Book(
      title: '1984',
      author: 'George Orwell',
      description: 'Detail of the Book',
    ),
    Book(
      title: 'Pride and Prejudice',
      author: 'Jane Austen',
      description: 'Detail of the Book',
    ),
  ];

  List<Book> sortedByAuthor() {
    final books = List<Book>.from(_books);
    books.sort((a, b) {
      final byAuthor = a.author.compareTo(b.author);
      if (byAuthor != 0) {
        return byAuthor;
      }
      return a.title.compareTo(b.title);
    });
    return books;
  }

  List<Book> sortedByTitle() {
    final books = List<Book>.from(_books);
    books.sort((a, b) => a.title.compareTo(b.title));
    return books;
  }
}
