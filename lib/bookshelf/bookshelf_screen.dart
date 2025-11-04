import 'package:booksy_app/models/book.model.dart';
import 'package:flutter/material.dart';

class BookshelfScreen extends StatelessWidget {
  BookshelfScreen({super.key});
  final List<Book> _books = [
    Book(
      id: 1,
      title: 'Book 1 test long title this is a long title testing',
      author: 'Author 1',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas fermentum et urna eu congue. Praesent laoreet ex vitae nunc rutrum rhoncus. Aenean vitae leo ut justo convallis bibendum a ut ex. Vestibulum ac risus et nunc condimentum feugiat nec sit amet ante.',
      coverUrl: 'assets/images/book1.jpg',
    ),
    Book(
      id: 2,
      title: 'Book 2',
      author: 'Author 2',
      description:
          'Etiam finibus malesuada lectus. Donec varius risus nulla, scelerisque mollis ante pretium nec. Pellentesque placerat lorem accumsan varius rhoncus. Nullam laoreet lectus dui, eget semper ante fringilla a. Aliquam ac massa id velit consectetur pretium eu a diam. Fusce tincidunt dolor id lobortis rhoncus. Phasellus quis feugiat justo.',
      coverUrl: 'assets/images/book2.jpg',
    ),
    Book(
      id: 3,
      title: 'Book 3',
      author: 'Author 3',
      description:
          'Nunc ullamcorper risus vitae rutrum pulvinar. Aenean id faucibus erat.',
      coverUrl: 'assets/images/book3.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (_books.isEmpty) {
      return Center(
        child: Text(
          'No books found',
          style: Theme.of(context).textTheme.headlineLarge,
          textAlign: TextAlign.center,
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: _books.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => (),
          child: Ink.image(
            image: AssetImage(_books[index].coverUrl),
            fit: BoxFit.fill,
          ),
        );
      },
    );
  }
}
