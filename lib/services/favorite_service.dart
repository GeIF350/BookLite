class FavoriteService {
  static final FavoriteService _instance = FavoriteService._internal();
  factory FavoriteService() => _instance;
  FavoriteService._internal();

  final List<Map<String, String>> _favorites = [];

  List<Map<String, String>> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String title) => _favorites.any((b) => b['title'] == title);

  void toggleFavorite(Map<String, String> book) {
    final idx = _favorites.indexWhere((b) => b['title'] == book['title']);
    if (idx >= 0) {
      _favorites.removeAt(idx);
    } else {
      _favorites.add(book);
    }
  }
}
