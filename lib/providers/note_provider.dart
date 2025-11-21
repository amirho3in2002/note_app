import 'package:flutter/foundation.dart';
import '../models/note.dart';
import 'package:uuid/uuid.dart';

class NoteProvider with ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> getNotesByCategory(String categoryId) =>
      _notes.where((note) => note.categoryId == categoryId).toList();

  void addNote(String title, String content, String categoryId) {
    final newNote = Note(
      id: const Uuid().v4(),
      title: title,
      content: content,
      categoryId: categoryId,
    );
    _notes.add(newNote);
    notifyListeners();
  }

  void removeNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }

  void updateNote(String id, String newTitle, String newContent) {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index] = Note(
        id: id,
        title: newTitle,
        content: newContent,
        categoryId: _notes[index].categoryId,
      );
      notifyListeners();
    }
  }
}
