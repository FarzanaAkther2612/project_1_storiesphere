import 'package:flutter/material.dart';
import '../cards/add_book_card.dart';
import '../cards/book_card.dart';

class HorizontalBookList extends StatelessWidget {
  final List<Map<String, dynamic>> books = [
    {
      'title': 'Add a book',
      'subtitle': 'Is there a book you are reading?',
      'isAddCard': true,
    },
    {
      'title': 'The Secret Garden',
      'day': 'Day 12',
      'pages': 'p. 143',
      'totalPages': '/260',
      'date': '03/09/25',
      'status': 'First reading',
      'coverImage': 'assets/images/secret_garden.png',
      'isAddCard': false,
    },
    {
      'title': 'Harry Potter and\nthe Goblet of Fire',
      'day': 'Day 15',
      'pages': 'p. 230',
      'totalPages': '/287',
      'date': '20/05/25',
      'status': 'First reading',
      'coverImage': 'assets/images/harry_potter.png',
      'isAddCard': false,
    },
    {
      'title': 'The Kite Runner',
      'day': 'Day 8',
      'pages': 'p. 101',
      'totalPages': '/275',
      'date': '14/10/23',
      'status': 'First reading',
      'coverImage': 'assets/images/kite_runner.png',
      'isAddCard': false,
    },
    {
      'title': 'Dracula',
      'day': 'Day 23',
      'pages': 'p. 295',
      'totalPages': '/310',
      'date': '08/06/23',
      'status': 'First reading',
      'coverImage': 'assets/images/dracula.png',
      'isAddCard': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          if (book['isAddCard']) {
            return AddBookCard();
          } else {
            return BookCard(book: book);
          }
        },
      ),
    );
  }
}
