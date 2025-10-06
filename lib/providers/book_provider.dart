import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/mock_book_service.dart';

class BookProvider with ChangeNotifier {
  final MockBookService _service = MockBookService();
  List<Book> _books = [];
  Set<String> _favorites = {};

  List<Book> get books => _books;
  List<Book> get favorites => _books.where((b) => _favorites.contains(b.id)).toList();
  int get favoritesCount => _favorites.length;

  Future<void> loadBooks() async {
    _books = await _service.getAll();
    notifyListeners();
  }

  Future<void> addBook(Book book) async {
    final added = await _service.create(book);
    _books.insert(0, added);
    notifyListeners();
  }

  Future<void> updateBook(Book b) async {
    await _service.update(b);
    final idx = _books.indexWhere((x) => x.id == b.id);
    if (idx >= 0) _books[idx] = b;
    notifyListeners();
  }

  Future<void> removeBook(String id) async {
    await _service.delete(id);
    _books.removeWhere((b) => b.id == id);
    _favorites.remove(id);
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) _favorites.remove(id);
    else _favorites.add(id);
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.contains(id);
  List<Book> search(String query) {
  final q = query.toLowerCase();
  return _books.where((b) =>
    b.title.toLowerCase().contains(q) ||
    b.author.toLowerCase().contains(q) ||
    b.category.toLowerCase().contains(q)
  ).toList();
}
}
