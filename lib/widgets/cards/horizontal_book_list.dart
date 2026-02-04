import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/widgets/cards/add_book_card.dart';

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
      height: 254,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        itemBuilder: (context, index) {
          final Map<String, dynamic> book = books[index];
          if (book['isAddBook'] == true) {
            return AddBookCard();
          } else {
            return BookCard(book: book);
          }
        },
      ),
    );
  }
}

class BookCard extends StatelessWidget {
  final Map<String, dynamic> book;
  const BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  book['day'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFEDDEE5),
                  ),
                ),

                Row(
                  children: [
                    Text(
                      book['pages'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFEDDEE5),
                      ),
                    ),
                    Text(
                      book['totalPages'],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFEDDEE5),
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.edit, size: 16, color: Color(0xFFEDDEE5)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/The Secret Garden/png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book['title'],
                    style: GoogleFonts.nunitoSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
