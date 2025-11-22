import 'package:booksy_app/book_details/book_details_screen.dart';
import 'package:booksy_app/models/book.model.dart';
import 'package:booksy_app/services/books_service.dart';
import 'package:booksy_app/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookshelfScreen extends StatelessWidget {
  BookshelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookshelfBloc, BookshelfState>(
      builder: (context, bookshelf) {
        if (bookshelf.bookIds.isEmpty) {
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
          itemCount: bookshelf.bookIds.length,
          itemBuilder: (context, index) {
            return BookCoverItem(bookId: bookshelf.bookIds[index]);
          },
        );
      },
    );
  }
}

class BookCoverItem extends StatefulWidget {
  final int bookId;
  const BookCoverItem({required this.bookId, super.key});

  @override
  State<BookCoverItem> createState() => _BookCoverItemState();
}

class _BookCoverItemState extends State<BookCoverItem> {
  Book? _book;

  @override
  void initState() {
    super.initState();
    _getBook(widget.bookId);
  }

  void _getBook(int bookId) async {
    var book = await BooksService().getBookById(bookId);
    setState(() {
      _book = book;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_book == null) {
      return Center(
        child: Center(child: CircularProgressIndicator()),
      );
    } else {
    return InkWell(
      onTap: () => _openBookDetails(context),
      child: Ink.image(
        image: AssetImage(_book?.coverUrl ?? 'assets/images/placeholder_img.jpg'),
          fit: BoxFit.fill,
        ),
      );
    }
  }

  _openBookDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailsScreen(book: _book!)),
    );
  }
}
