import 'package:flutter/material.dart';
import '../cards/add_book_card.dart';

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

          if (book['isAddCard'] == true) {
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
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsGeometry.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  book['day'],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9A8FB9),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      book['pages'],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      book['totalPages'],
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.edit, size: 16, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 12),

          // Book Title
          Text(
            book['title'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 12),

          // Book Cover and Details Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Book Cover
              Container(
                width: 80,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    book['coverImage'],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(Icons.book, size: 40, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),

              SizedBox(width: 12),

              // Details Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date
                    Text(
                      book['date'],
                      style: TextStyle(fontSize: 12, color: Color(0xFFC4B5D3)),
                    ),
                    Text(
                      book['status'],
                      style: TextStyle(fontSize: 12, color: Color(0xFFC4B5D3)),
                    ),

                    SizedBox(height: 8),

                    // No notes
                    Row(
                      children: [
                        Icon(Icons.note_outlined, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          'No notes',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 12),

          // Bottom Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Play Button
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFB8A8CC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.play_arrow, color: Colors.white, size: 20),
              ),
              SizedBox(width: 8),
              // Menu Button
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFB8A8CC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.menu, color: Colors.white, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
