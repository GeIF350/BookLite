import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/book.dart';
import '../../providers/book_provider.dart';

class BookFormPage extends StatefulWidget {
  const BookFormPage({Key? key}) : super(key: key);

  @override
  State<BookFormPage> createState() => _BookFormPageState();
}

class _BookFormPageState extends State<BookFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _coverCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _loading = false;
  String? _editingId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg != null && arg is Book && _editingId == null) {
      _editingId = arg.id;
      _titleCtrl.text = arg.title;
      _authorCtrl.text = arg.author;
      _coverCtrl.text = arg.coverUrl;
      _categoryCtrl.text = arg.category;
      _descCtrl.text = arg.description;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    _coverCtrl.dispose();
    _categoryCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final bp = Provider.of<BookProvider>(context, listen: false);

    // Se estiver editando, atualiza; senão cria.
    if (_editingId != null) {
      final updated = Book(
        id: _editingId!,
        title: _titleCtrl.text.trim(),
        author: _authorCtrl.text.trim(),
        coverUrl: _coverCtrl.text.trim().isEmpty ? 'https://picsum.photos/seed/${Uuid().v4()}/200/300' : _coverCtrl.text.trim(),
        category: _categoryCtrl.text.trim(),
        description: _descCtrl.text.trim(), imageUrl: '',
      );
      await bp.updateBook(updated);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Livro atualizado')));
    } else {
      final newBook = Book(
        id: const Uuid().v4(), // id temporário; Mock service também gera outro id ao criar
        title: _titleCtrl.text.trim(),
        author: _authorCtrl.text.trim(),
        coverUrl: _coverCtrl.text.trim().isEmpty ? 'https://picsum.photos/seed/${Uuid().v4()}/200/300' : _coverCtrl.text.trim(),
        category: _categoryCtrl.text.trim(),
        description: _descCtrl.text.trim(), imageUrl: '',
      );
      await bp.addBook(newBook);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Livro adicionado')));
    }

    setState(() => _loading = false);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = _editingId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Livro' : 'Adicionar Livro'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(labelText: 'Título', border: OutlineInputBorder()),
                  validator: (v) => (v != null && v.trim().length >= 2) ? null : 'Informe um título válido',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _authorCtrl,
                  decoration: const InputDecoration(labelText: 'Autor', border: OutlineInputBorder()),
                  validator: (v) => (v != null && v.trim().length >= 2) ? null : 'Informe o autor',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _coverCtrl,
                  decoration: const InputDecoration(labelText: 'URL da capa (opcional)', border: OutlineInputBorder()),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _categoryCtrl,
                  decoration: const InputDecoration(labelText: 'Categoria', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(labelText: 'Descrição', border: OutlineInputBorder()),
                  maxLines: 5,
                  validator: (v) => (v != null && v.trim().length >= 10) ? null : 'Descrição muito curta',
                ),
                const SizedBox(height: 20),
                _loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14)),
                        child: Text(isEditing ? 'Salvar alterações' : 'Adicionar Livro'),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
