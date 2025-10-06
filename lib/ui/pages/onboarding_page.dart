import 'package:flutter/material.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5ZUVwrK6PLXRt4PJw7nIjI9mrHMMbKZyxsQ&s',
      'title': 'Leia em qualquer lugar',
      'desc': 'Leve seus livros com você e leia quando quiser.'
      
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5ESF548bjOLki1cHO4dyedO1VOTYeo-YhrQ&s',
      'title': 'Descubra Livros',
      'desc': 'Explore novas categorias e descubra novos autores.'
    },
    {
      'image': 'https://editoraforum.com.br/wp-content/uploads/2023/03/AdobeStock_84426028.jpeg',
      'title': 'Gerencie Facilmente',
      'desc': 'Adicione, edite e organize seus livros favoritos.'
    },
  ];

  void _nextPage() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              onPageChanged: (i) => setState(() => _index = i),
              itemCount: _pages.length,
              itemBuilder: (_, i) {
                final page = _pages[i];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(page['image']!, height: 280),
                    const SizedBox(height: 30),
                    Text(page['title']!, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(page['desc']!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (i) => Container(
                      margin: const EdgeInsets.all(4),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _index == i ? Colors.indigo : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    )),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(_index == _pages.length - 1 ? 'Começar' : 'Próximo'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                    child: const Text('Pular'),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
