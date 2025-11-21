import 'package:flutter/material.dart';
import '../models/category.dart' as model;
import '../screens/category_screen.dart';

class CategoryTile extends StatelessWidget {
  final model.Category category;

  const CategoryTile({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        title: Text(
          category.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black87),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.indigo),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CategoryScreen(category: category)),
          );
        },
      ),
    );
  }
}
