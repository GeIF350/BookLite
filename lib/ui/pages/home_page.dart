import 'package:flutter/material.dart';
import '../widgets/book_card.dart';
import '../../models/book.dart';
import 'discover_page.dart';
import 'profile_page.dart';

/// Página principal do app, com navegação por abas.
/// Possui abas: Home (livros), Favoritos, Descobrir e Perfil.
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0; // Índice da aba selecionada
  String _search = ''; // Texto de busca (não filtra de verdade)
  final String _email = 'user@booklite.com'; // Email fictício do perfil

  // Lista fixa de livros para exibir nas abas
  final List<Book> _demoBooks = [
    Book(
      id: '1',
      title: 'O Senhor dos Anéis',
      author: 'J.R.R. Tolkien',
      imageUrl: 'https://harpercollins.com.br/cdn/shop/files/9786555114249.jpg?v=1754636754',
      description: 'Uma aventura épica na Terra Média.', coverUrl: 'https://harpercollins.com.br/cdn/shop/files/9786555114249.jpg?v=1754636754', category: '',
    ),
    Book(
      id: '2',
      title: '1984',
      author: 'George Orwell',
      imageUrl: 'https://cdn.awsli.com.br/1304/1304678/produto/85900220/61b06e91a9.jpg',
      description: 'Um clássico distópico sobre vigilância e liberdade.', coverUrl: 'https://cdn.awsli.com.br/1304/1304678/produto/85900220/61b06e91a9.jpg', category: '',
    ),
    Book(
      id: '3',
      title: 'Dom Casmurro',
      author: 'Machado de Assis',
      imageUrl: 'https://m.media-amazon.com/images/I/416E0ngf0xL._SY445_SX342_ML2_.jpg',
      description: 'Um dos maiores romances da literatura brasileira.', coverUrl: 'https://m.media-amazon.com/images/I/416E0ngf0xL._SY445_SX342_ML2_.jpg', category: '',
    ),
    Book(
      id: '4',
      title: 'Harry Potter',
      author: 'J.K. Rowling',
      imageUrl: 'https://m.media-amazon.com/images/I/81ibfYk4qmL._SY425_.jpg',
      description: 'O início da saga do bruxo mais famoso do mundo.', coverUrl: 'https://m.media-amazon.com/images/I/81ibfYk4qmL._SY425_.jpg', category: '',
    ),
    Book(
      id: '5',
      title: 'O Pequeno Príncipe',
      author: 'Antoine de Saint-Exupéry',
      imageUrl: 'https://m.media-amazon.com/images/I/81TmOZIXvzL._SY466_.jpg',
      description: 'Uma fábula sobre amizade, amor e essência da vida.', coverUrl: 'https://m.media-amazon.com/images/I/81TmOZIXvzL._SY466_.jpg', category: '',
    ),
    Book(
      id: '6',
      title: 'A Revolução dos Bichos',
      author: 'George Orwell',
      imageUrl: 'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcQLqULaT6WyZKYFZpbtDz7CC7AM_Htl0PrIY8x6eGv-I94j-YC0CGVU3Em-IvkUaTJmP0SDP5u6fFqkuOZjQBFBUSTmVikAetmL_3Pz6F2hpRhaqbSANj1P&usqp=CAc',
      description: 'Uma sátira sobre o poder e a corrupção.', coverUrl: 'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcQLqULaT6WyZKYFZpbtDz7CC7AM_Htl0PrIY8x6eGv-I94j-YC0CGVU3Em-IvkUaTJmP0SDP5u6fFqkuOZjQBFBUSTmVikAetmL_3Pz6F2hpRhaqbSANj1P&usqp=CAc', category: '',
    ),
    Book(
      id: '7',
      title: 'Capitães da Areia',
      author: 'Jorge Amado',
      imageUrl: 'media-amazon.com/images/I/816CKGW3kXL.jpg',
      description: 'A história de meninos de rua em Salvador.', coverUrl: 'https://m.media-amazon.com/images/I/816CKGW3kXL.jpg', category: '',
    ),
  ];

  // Lista local de favoritos (apenas IDs dos livros favoritados)
  final List<Book> _favorites = [];

  /// Adiciona ou remove um livro dos favoritos.
  /// Se adicionar, muda para a aba de Favoritos.
  void _toggleFavorite(Book book) {
    setState(() {
      final idx = _favorites.indexWhere((b) => b.id == book.id);
      if (idx >= 0) {
        // Remove dos favoritos se já estiver
        _favorites.removeAt(idx);
      } else {
        // Adiciona aos favoritos e muda para a aba Favoritos
        _favorites.add(book);
        _index = 1; // 1 = Favoritos
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Lista de abas/telas do app
    final List<Widget> _tabs = [
      _buildHomeTab(),        // Aba Home
      _buildFavoritesTab(),   // Aba Favoritos
      const DiscoverPage(),   // Aba Descobrir
      ProfilePage(email: _email), // Aba Perfil
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('BookLite'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Simula logout e volta para tela de login
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: _tabs[_index], // Mostra a aba selecionada
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add),
        onPressed: () {
          // Navega para o formulário de cadastro de livro
          Navigator.pushNamed(context, '/book_form');
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i), // Troca de aba
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Descobrir'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  /// Aba principal - Mostra listas horizontais de livros por categoria
  Widget _buildHomeTab() {
    // Define categorias fictícias usando sublistas dos livros
    final Map<String, List<Book>> categorias = {
      'Populares': _demoBooks.sublist(0, 3),
      'Clássicos': _demoBooks.sublist(3, 6),
      'Recomendados': _demoBooks.sublist(1, 5),
    };

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          // Campo de busca (apenas visual)
          TextField(
            decoration: const InputDecoration(
              hintText: 'Pesquisar livros...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
          const SizedBox(height: 10),
          // Exibe as listas horizontais por categoria
          Expanded(
            child: ListView(
              children: categorias.entries.map((entry) {
                final categoria = entry.key;
                final livros = entry.value;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título da categoria
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                      child: Text(
                        categoria,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // Lista horizontal de cards de livros
                    SizedBox(
                      height: 340,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: livros.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) {
                          final book = livros[i];
                          final isFav = _favorites.any((b) => b.id == book.id);
                          return SizedBox(
                            width: 150,
                            child: Stack(
                              children: [
                                // Card do livro
                                BookCard(
                                  book: book,
                                  onTap: () {
                                    Navigator.pushNamed(context, '/book_detail', arguments: book);
                                  },
                                ),
                                // Ícone de favorito (coração) só aparece na Home
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () => _toggleFavorite(book),
                                    child: Icon(
                                      isFav ? Icons.favorite : Icons.favorite_border,
                                      color: isFav ? Colors.red : Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// Aba de Favoritos - Mostra os livros favoritados em grid, sem coração
  Widget _buildFavoritesTab() {
    final favs = _favorites;
    if (favs.isEmpty) {
      return const Center(child: Text('Nenhum livro favoritado ainda 😔'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
      ),
      itemCount: favs.length,
      itemBuilder: (_, i) {
        final book = favs[i];
        // Apenas mostra o card, sem botão de favoritar
        return BookCard(
          book: book,
          onTap: () {
            Navigator.pushNamed(context, '/book_detail', arguments: book);
          },
        );
      },
    );
  }
}