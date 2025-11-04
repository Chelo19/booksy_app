import 'package:booksy_app/models/book.model.dart';
import 'package:booksy_app/book_details/book_details_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Book> _books = [
    Book(
      id: 1,
      title: 'Book 1 test long title this is a long title testing',
      author: 'Author 1',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas fermentum et urna eu congue. Praesent laoreet ex vitae nunc rutrum rhoncus. Aenean vitae leo ut justo convallis bibendum a ut ex. Vestibulum ac risus et nunc condimentum feugiat nec sit amet ante. Maecenas dictum ut quam non vehicula. Duis interdum ex quis diam tempor, vel facilisis ligula ultrices. Nullam efficitur arcu ut aliquet dapibus. Proin euismod nunc non dolor bibendum vehicula. Aenean orci lectus, facilisis at iaculis non, feugiat nec lorem. Integer auctor eros ut ex malesuada, nec tristique ipsum dignissim. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas fermentum et urna eu congue. Praesent laoreet ex vitae nunc rutrum rhoncus. Aenean vitae leo ut justo convallis bibendum a ut ex. Vestibulum ac risus et nunc condimentum feugiat nec sit amet ante. Maecenas dictum ut quam non vehicula. Duis interdum ex quis diam tempor, vel facilisis ligula ultrices. Nullam efficitur arcu ut aliquet dapibus. Proin euismod nunc non dolor bibendum vehicula. Aenean orci lectus, facilisis at iaculis non, feugiat nec lorem. Integer auctor eros ut ex malesuada, nec tristique ipsum dignissim.',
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
    Book(
      id: 4,
      title: 'Book 4',
      author: 'Author 4',
      description:
          'Nunc ullamcorper risus vitae rutrum pulvinar. Aenean id faucibus erat.',
      coverUrl: 'assets/images/book4.jpg',
    ),
    Book(
      id: 5,
      title: 'Book 5',
      author: 'Author 5',
      description:
          'Nunc ullamcorper risus vitae rutrum pulvinar. Aenean id faucibus erat.',
      coverUrl: 'assets/images/book5.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Mis Libros',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        Expanded(child: BookList(bookList: _books)),
      ],
    );
  }
}

class BookList extends StatelessWidget {
  const BookList({super.key, required this.bookList});

  final List<Book> bookList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: bookList.length,
      itemBuilder: (context, index) {
        return ListItemBook(book: bookList[index]);
      },
    );
  }
}

class ListItemBook extends StatelessWidget {
  const ListItemBook({required this.book, super.key});
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 170,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            _openBookDetails(context, book);
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              spacing: 8,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(book.coverUrl),
                ),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: Theme.of(context).textTheme.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        book.author,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        book.description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openBookDetails(BuildContext context, Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailsScreen(book: book)),
    );
  }
}
