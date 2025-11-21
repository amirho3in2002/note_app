import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart' as model;
import '../providers/note_provider.dart';
import '../widgets/note_tile.dart';
import 'note_form_screen.dart';

class CategoryScreen extends StatelessWidget {
  final model.Category category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NoteProvider>().getNotesByCategory(category.id);

    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: notes.isEmpty
          ? const Center(
              child: Text(
                "هیچ یادداشتی وجود ندارد",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: notes.length,
              itemBuilder: (ctx, i) => NoteTile(note: notes[i]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NoteFormScreen(categoryId: category.id),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
