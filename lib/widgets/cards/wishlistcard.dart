import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/pages/bookdetail.dart';
import 'package:storiesphere/services/book_db.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/BookDetailScreen.dart';

class Wishlistcard extends StatefulWidget {
  @override
  State<Wishlistcard> createState() => _WishlistcardState();
}

class _WishlistcardState extends State<Wishlistcard> {
  final BookDatabase _bookDb = BookDatabase();
  List<Book> _wishlistBooks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWishlistBooks();
  }

  Future<void> _loadWishlistBooks() async {
    try {
      final allBooks = await _bookDb.getAllBooks();
      final wishlist = allBooks.where((book) => book.wishlisted).toList();

      setState(() {
        _wishlistBooks = wishlist;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
      setState(() {
        _isLoading = false;
      });
}
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Wishlist',
                style: GoogleFonts.nunitoSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBB96C1),
                ),
              ),
              if (!_isLoading)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFFD3D0E5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_wishlistBooks.length}',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6C5F8D),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 16),
          if (_isLoading)
            Center(child: CircularProgressIndicator(color: Color(0xFFBB96C1)))
          else if (_wishlistBooks.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 48,
                      color: Color(0xFFD3D0E5),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'No books in wishlist yet',
                      style: GoogleFonts.nunitoSans(
                        fontSize: 16,
                        color: Color(0xFFD3D0E5),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _wishlistBooks.length,
              itemBuilder: (context, index) {
                final book = _wishlistBooks[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailPage(book: book),
                      ),
                    ).then((_) {
                      // Refresh after returning from detail page
                      _loadWishlistBooks();
                    });
                  },
                  child: WishlistTile(
                    bookName: book.name,
                    authorName: book.author,
                    bookCover: book.imageURL,
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class WishlistTile extends StatelessWidget {
  final String bookName;
  final String authorName;
  final String bookCover;

  const WishlistTile({
    super.key,
    required this.bookName,
    required this.authorName,
    required this.bookCover,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Container(
            width: double.infinity,
            height: 110.0,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white60,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                SizedBox(width: 70.0),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bookName,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                        SizedBox(height: 4),
                        Text(
                          authorName,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -5,
          left: 20,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.white70,
              border: Border.all(color: Colors.white70, width: 5.0),
            ),
            child: bookCover.isNotEmpty
                ? Image.network(
                    bookCover,
                    width: 70.0,
                    height: 100.0,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 70.0,
                        height: 100.0,
                        color: Colors.grey[300],
                        child: Icon(Icons.book, color: Colors.black54),
                      );
                    },
                  )
                : Container(
                    width: 70.0,
                    height: 100.0,
                    color: Colors.white70,
                    child: Icon(Icons.book, color: Colors.black54),
                  ),
          ),
        ),
      ],
    );
  }
}
