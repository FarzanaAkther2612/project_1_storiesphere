import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/pages/reading_timer_screen.dart';

class BookDetailScreen extends StatefulWidget {
  final Map<String, dynamic> book;

  const BookDetailScreen({Key? key, required this.book}) : super(key: key);

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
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
                    widget.book['title'] ?? 'Unknown Title',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 250),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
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
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF6C5F8D),
                                ),
                              ),
                              SizedBox(width: 12),

                              Expanded(
                                child: Container(
                                  height: 1.5,
                                  color: Color(0xFF6C5F8D).withOpacity(0.3),
                                ),
                              ),
                              SizedBox(width: 12),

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
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: AnimatedSize(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            child: _isDescriptionExpanded
                                ? SingleChildScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        top: 16,
                                        bottom: 20,
                                      ),
                                      child: Text(
                                        widget.book['description'] ??
                                            "No description available.",
                                        style: GoogleFonts.hind(
                                          height: 1.6,
                                          fontSize: 16,
                                          color: const Color(0xFF797371),
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),

          Positioned(
            top: screenHeight * 0.28,
            left: 20,
            child: _buildBookCover(),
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
              width: 138,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Color(0xFFF5F5F5),
              ),
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ReadingTimerScreen(book: widget.book),
                        ),
                      );
                    },
                    icon: Icon(Icons.play_circle_fill),
                    color: Colors.grey[600],
                    iconSize: 40,
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                  SizedBox(width: 8),
                  Container(height: 28, width: 2, color: Colors.grey),
                  SizedBox(width: 8),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.edit),
                    color: Colors.grey[600],
                    iconSize: 40,
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookCover() {
    return Container(
      height: 200,
      width: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          widget.book['coverImage'] ?? '',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[300],
              child: const Icon(Icons.book, size: 60, color: Colors.grey),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBookDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.book['author'] ?? 'Unknown Author',
          style: GoogleFonts.nunitoSans(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.normal,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.book['genre'] ?? 'Unknown Genre',
          style: GoogleFonts.nunitoSans(
            fontSize: 20,
            color: Colors.white70,
            fontWeight: FontWeight.normal,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.book['status'] ?? '',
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
              leading: Icon(Icons.check_circle, color: Colors.grey[700]),
              title: Text('Mark as Completed'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Colors.grey[700]),
              title: Text('Delete Book'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
