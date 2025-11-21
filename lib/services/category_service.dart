import '../models/category.dart' as model;

class CategoryService {
  final List<model.Category> _categories = [];

  List<model.Category> getAll() => List.unmodifiable(_categories);

  void addCategory(model.Category category) {
    _categories.add(category);
  }

  void removeCategory(String id) {
    _categories.removeWhere((cat) => cat.id == id);
  }

  void updateCategory(String id, String newTitle) {
    final index = _categories.indexWhere((cat) => cat.id == id);
    if (index != -1) {
      _categories[index] = model.Category(id: id, title: newTitle);
    }
  }
}
