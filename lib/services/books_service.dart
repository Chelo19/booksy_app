import 'package:booksy_app/models/book.model.dart';

final List<Book> books = [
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

class BooksService {
  Future<List<Book>> getLastBooks() async {
    return Future.delayed(const Duration(milliseconds: 300), () => books);
  }

  Future<Book?> getBookById(int id) async {
    return Future.delayed(const Duration(milliseconds: 300), () => books.firstWhere((book) => book.id == id));
  }
}
