import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/pages/reading_timer_screen.dart';
import 'package:storiesphere/services/book_db.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({Key? key, required this.book}) : super(key: key);

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  final BookDatabase _bookDb = BookDatabase();
  bool _isDescriptionExpanded = false;
  bool _isFavorite = false;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFD3D0E5),

      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 30,
            child: Container(
              height: screenHeight * 0.5,
              decoration: const BoxDecoration(
                color: Color(0xFF9992BF),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(70),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 36),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 80,
                      height: 70,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                        color: Color(0xFF8F86B6),
                      ),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFFD3D0E5),
                          size: 36,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(right: 40),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isFavorite = !_isFavorite;
                              });
                            },
                            child: Icon(
                              _isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: _isFavorite ? Colors.red : Colors.white70,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _showOptionsMenu,
                            child: const Icon(
                              Icons.more_vert,
                              color: Colors.white70,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    widget.book.name,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),

          Positioned(
            top: screenHeight * 0.3,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBookCover(),

                const SizedBox(height: 20), // 20px spacing

                SizedBox(width: 365, child: _buildDescriptionSection()),
              ],
            ),
          ),

          Positioned(
            top: screenHeight * 0.30,
            left: 180,
            right: 20,
            child: _buildBookDetails(),
          ),
          Positioned(
            top: screenHeight * 0.45,

            right: 40,
            child: Container(
              width: 100,
              height: 80,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Color(0xFFF5F5F5),
                shape: BoxShape.rectangle,
              ),
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: IconButton(
                onPressed: () {
                  final bookMap = {
                    'bookId': widget.book.id,
                    'title': widget.book.name,
                    'author': widget.book.author,
                    'coverImage': widget.book.imageURL,
                    'currentPage': widget.book.pagesRead,
                    'totalPages': widget.book.pages,
                  };
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReadingTimerScreen(book: bookMap),
                    ),
                  );
                },
                icon: Icon(Icons.play_circle_fill),
                color: Colors.grey[600],
                iconSize: 40,
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isDescriptionExpanded = !_isDescriptionExpanded;
            });
          },
          child: Row(
            children: [
              Text(
                "Description",
                style: GoogleFonts.nunitoSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6C5F8D),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 1.5,
                  color: Color(0xFF6C5F8D).withOpacity(0.3),
                ),
              ),
              const SizedBox(width: 8),

              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Color(0xFF6C5F8D),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isDescriptionExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: _isDescriptionExpanded
              ? Text(
                  widget.book.description.isNotEmpty
                      ? widget.book.description
                      : "No description available.",
                  style: GoogleFonts.hind(
                    height: 1.5,
                    fontSize: 14,
                    color: const Color(0xFF797371),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildBookCover() {
    return Column(
      children: [
        Container(
          height: 200,
          width: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: widget.book.imageURL.isNotEmpty
                ? Image.network(
                    widget.book.imageURL,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.book,
                          size: 60,
                          color: Colors.grey,
                        ),
                      );
                    },
                  )
                : Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.book, size: 60, color: Colors.grey),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.book.author,
          style: GoogleFonts.nunitoSans(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.normal,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.book.genre.isNotEmpty
              ? widget.book.genre.first
              : 'Unknown Genre',
          style: GoogleFonts.nunitoSans(
            fontSize: 20,
            color: Colors.white70,
            fontWeight: FontWeight.normal,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.book.readingStatus ?? 'Reading',
          style: GoogleFonts.nunitoSans(
            fontSize: 20,
            color: Colors.white60,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  void _showOptionsMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF9992BF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(16)),
      ),

      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 20),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            ListTile(
              leading: Icon(
                Icons.remove_circle,
                color: Colors.grey[700],
                size: 34,
              ),
              title: Text(
                'Remove from Reading List',
                style: GoogleFonts.nunitoSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              subtitle: Text(
                'Book will be moved to "Read" or "To Read" or "Gave Up"',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.normal,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _removeFromReading();
              },
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Divider(color: Colors.white54),
            ),
            ListTile(
              leading: Icon(Icons.close, color: Colors.grey[700], size: 34),
              title: Text(
                'Cancel',
                style: GoogleFonts.nunitoSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _removeFromReading() async {
    // Show dialog to choose new status
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(
          child: Text(
            'Change Status',
            style: GoogleFonts.nunito(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _changeStatus('To Read');
            },
            child: Text('To Read'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _changeStatus('Read');
            },
            child: Text('Finished Reading'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _changeStatus('Gave up');
            },
            child: Text('Gave Up'),
          ),
        ],
      ),
    );
  }

  Future<void> _changeStatus(String newStatus) async {
    try {
      Map<String, dynamic> updates = {'reading_status': newStatus};

      if (newStatus == 'Read') {
        updates['pages_read'] = widget.book.pages;
        updates['progress'] = 1.0;
        updates['end_date'] = DateTime.now().toString().split(' ')[0];
      }

      await _bookDb.updateBookFields(widget.book.id, updates);

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Moved to "$newStatus"')));

        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error updating status')));
      }
    }
  }
}
