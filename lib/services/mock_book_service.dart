import 'package:uuid/uuid.dart';
import '../models/book.dart';

class MockBookService {
  final _uuid = Uuid();
  final List<Book> _books = List.generate(10, (i) {
    final id = Uuid().v4();
    return Book(
      id: id,
      title: 'Book $i',
      author: 'Author $i',
      coverUrl: 'https://m.media-amazon.com/images/I/71z42zpEwbL._SY466_.jpg',
      category: (i % 3 == 0) ? 'Fiction' : (i % 3 == 1) ? 'Romance' : 'History',
      description: 'Description for Book $i. Lorem ipsum dolor sit amet...', imageUrl: '',
    );
  });

  Future<List<Book>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List<Book>.from(_books);
  }

  Future<Book> create(Book book) async {
    final newBook = book.copyWith(id: _uuid.v4());
    _books.insert(0, newBook);
    return newBook;
  }

  Future<Book> update(Book updated) async {
    final idx = _books.indexWhere((b) => b.id == updated.id);
    if (idx >= 0) _books[idx] = updated;
    return updated;
  }

  Future<void> delete(String id) async {
    _books.removeWhere((b) => b.id == id);
  }
}
