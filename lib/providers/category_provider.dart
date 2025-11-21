import 'package:flutter/foundation.dart';
import '../models/category.dart' as model;
import 'package:uuid/uuid.dart';

class CategoryProvider with ChangeNotifier {
  final List<model.Category> _categories = [];

  List<model.Category> get categories => List.unmodifiable(_categories);

  void addCategory(String title) {
    final newCategory = model.Category(
      id: const Uuid().v4(),
      title: title,
    );
    _categories.add(newCategory);
    notifyListeners();
  }

  void removeCategory(String id) {
    _categories.removeWhere((cat) => cat.id == id);
    notifyListeners();
  }

  void updateCategory(String id, String newTitle) {
    final index = _categories.indexWhere((cat) => cat.id == id);
    if (index != -1) {
      _categories[index] = model.Category(id: id, title: newTitle);
      notifyListeners();
    }
  }
}
