import '../models/note.dart';

class NoteService {
  final List<Note> _notes = [];

  List<Note> getByCategory(String categoryId) =>
      _notes.where((note) => note.categoryId == categoryId).toList();

  void addNote(Note note) {
    _notes.add(note);
  }

  void removeNote(String id) {
    _notes.removeWhere((note) => note.id == id);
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
    }
  }
}
