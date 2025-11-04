import 'package:booksy_app/models/book_category.model.dart';
import 'package:booksy_app/utils/hex_to_color.utils.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BookCategoriesGrid();
  }
}

class BookCategoriesGrid extends StatelessWidget {
  BookCategoriesGrid({super.key});

  final List<BookCategory> _bookCategories = [
    BookCategory(id: 1, name: 'Ficción', hexColor: '#FF0000'),
    BookCategory(id: 2, name: 'No Ficción', hexColor: '#00FF00'),
    BookCategory(id: 3, name: 'Infantil', hexColor: '#0000FF'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        itemCount: _bookCategories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
        ),
        itemBuilder: (context, index) {
          return TileCategory(bookCategory: _bookCategories[index]);
        },
      ),
    );
  }
}

class TileCategory extends StatelessWidget {
  final BookCategory bookCategory;

  const TileCategory({required this.bookCategory, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _navigateToBooksByCategory(context, bookCategory),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hexToColor(bookCategory.hexColor).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            bookCategory.name,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  void _navigateToBooksByCategory(BuildContext context, BookCategory bookCategory) {
    print('navigate to books by category: ${bookCategory.name}');
  }
}
