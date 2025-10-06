import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/book.dart';
import '../../providers/book_provider.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Book bookArg = ModalRoute.of(context)!.settings.arguments as Book;
    final bp = Provider.of<BookProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              // Abre form passando o livro para edição
              await Navigator.pushNamed(context, '/book_form', arguments: bookArg);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (contextDialog) => AlertDialog(
                  title: const Text('Excluir livro'),
                  content: const Text('Deseja realmente excluir este livro?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(contextDialog, false),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(contextDialog, true),
                      child: const Text('Excluir'),
                    ),
                  ],
                ),
              );
              if (ok == true) {
                await bp.removeBook(bookArg.id);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Livro excluído')));
                // volta para home
                Navigator.popUntil(context, ModalRoute.withName('/home'));
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 320,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(bookArg.coverUrl, fit: BoxFit.cover, width: double.infinity, errorBuilder: (_,__,___) {
                    return Container(color: Colors.grey[200], child: const Icon(Icons.broken_image, size: 80, color: Colors.grey));
                  }),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: Text(bookArg.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Autor: ${bookArg.author}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.indigo[50], borderRadius: BorderRadius.circular(8)),
                    child: Text(bookArg.category, style: const TextStyle(color: Colors.indigo)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(bookArg.description, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
