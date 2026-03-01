import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/services/book_db.dart';
import 'package:storiesphere/model/book_model.dart';

class ReadingStatusCard extends StatefulWidget {
  @override
  State<ReadingStatusCard> createState() => _ReadingStatusCardState();
}

class _ReadingStatusCardState extends State<ReadingStatusCard> {
  final BookDatabase _bookDb = BookDatabase();
  List<Book> _readingBooks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadReadingBooks();
  }

  Future<void> _loadReadingBooks() async {
    // Get currently reading books from stream
    _bookDb.getCurrentlyReading().listen((books) {
      if (mounted) {
        setState(() {
          _readingBooks = books;
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: _isLoading
          ? Row(
              children: [
                CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFFBB96C1),
                ),
                SizedBox(width: 16),
                Text(
                  'Loading...',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFBB96C1),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: Text(
                    _readingBooks.isEmpty
                        ? 'No books reading yet'
                        : 'You are reading ${_readingBooks.length} ${_readingBooks.length == 1 ? 'book' : 'books'}.',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFBB96C1),
                    ),
                  ),
                ),
                if (_readingBooks.isNotEmpty)
                  StackedBookCoversSimple(books: _readingBooks),
              ],
            ),
    );
  }
}

class StackedBookCoversSimple extends StatelessWidget {
  final List<Book> books;

  const StackedBookCoversSimple({required this.books});

  @override
  Widget build(BuildContext context) {
    int count = books.length > 4 ? 4 : books.length;

    return SizedBox(
      width: 40 + (25 * (count - 1)),
      height: 40,
      child: Stack(
        children: [
          for (int i = 0; i < count; i++)
            Positioned(
              left: i * 20.0,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey[300],
                  child: ClipOval(
                    child: books[i].imageURL.isNotEmpty
                        ? Image.network(
                            books[i].imageURL,
                            fit: BoxFit.cover,
                            width: 36,
                            height: 36,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.book,
                                size: 18,
                                color: Colors.grey,
                              );
                            },
                          )
                        : Icon(Icons.book, size: 18, color: Colors.grey),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
