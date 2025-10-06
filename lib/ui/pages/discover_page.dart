import 'package:flutter/material.dart';
import '../../services/favorite_service.dart';

/// Página "Descobrir" com listas horizontais de livros por categoria fictícia.
/// Permite favoritar livros, que vão para a tela de favoritos global.
class DiscoverPage extends StatefulWidget {
  const DiscoverPage({Key? key}) : super(key: key);

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final FavoriteService _favoriteService = FavoriteService();

  @override
  Widget build(BuildContext context) {
    // Categorias fictícias com livros de exemplo
    final Map<String, List<Map<String, String>>> categorias = {
      'Fantasia': [
        {
          'title': 'Corte de névoa e fúria',
          'author': 'Sarah J. Maas',
          'img': 'https://m.media-amazon.com/images/I/51ABE9BWQbL._SY445_SX342_ML2_.jpg'
        },
        {
          'title': 'As brumas de Avalon',
          'author': 'Marion Zimmer Bradley',
          'img': 'https://m.media-amazon.com/images/I/51Y8AVWWCBL._SY445_SX342_ML2_.jpg'
        },
      ],
      'Juvenil': [
        {
          'title': 'Diário de um Banana',
          'author': 'Jeff Kinney',
          'img': 'https://m.media-amazon.com/images/I/41gBzGDn3XL._SY445_SX342_ML2_.jpg'
        },
        {
          'title': 'Harry Potter e a Pedra Filosofal',
          'author': 'J.K. Rowling',
          'img': 'https://m.media-amazon.com/images/I/81ibfYk4qmL._SY425_.jpg'
        },
      ],
      'Destaques': [
        {
          'title': 'Corte de névoa e fúria',
          'author': 'Sarah J. Maas',
          'img': 'https://m.media-amazon.com/images/I/51ABE9BWQbL._SY445_SX342_ML2_.jpg'
        },
        {
          'title': 'Diário de um Banana',
          'author': 'Jeff Kinney',
          'img': 'https://m.media-amazon.com/images/I/41gBzGDn3XL._SY445_SX342_ML2_.jpg'
        },
      ]
    };

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Discover', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Pesquisar livros...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            // Exibe listas horizontais por categoria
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
                            final b = livros[i];
                            final isFav = _favoriteService.isFavorite(b['title']!);
                            return SizedBox(
                              width: 150,
                              child: Stack(
                                children: [
                                  Card(
                                    child: InkWell(
                                      onTap: () {},
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          Expanded(
                                            child: ClipRRect(
                                              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                                              child: Image.network(
                                                b['img']!,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 60),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                            child: Text(
                                              b['title']!,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                            child: Text(
                                              b['author']!,
                                              style: const TextStyle(fontSize: 12, color: Colors.grey),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Ícone de favorito (coração)
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _favoriteService.toggleFavorite(b);
                                        });
                                        if (!_favoriteService.isFavorite(b['title']!)) {
                                          // Se acabou de desfavoritar, não navega
                                          return;
                                        }
                                        Navigator.pushNamed(context, '/favoritos');
                                      },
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
      ),
    );
  }
}
