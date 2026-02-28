import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/model/book_model.dart';
import 'package:storiesphere/services/book_db.dart';
import 'package:storiesphere/pages/BookDetailScreen.dart';
import 'package:storiesphere/pages/reading_timer_screen.dart';
import '../cards/add_book_card.dart';

class HorizontalBookList extends StatefulWidget {
  @override
  State<HorizontalBookList> createState() => _HorizontalBookListState();
}

class _HorizontalBookListState extends State<HorizontalBookList> {
  final BookDatabase _bookDb = BookDatabase();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 254,
      child: StreamBuilder<List<Book>>(
        stream: _bookDb.getCurrentlyReading(),
        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: Color(0xFF9A8FB9)),
            );
          }

          // Error state
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading books',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          // Get books
          final books = snapshot.data ?? [];

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length + 1, // +1 for Add Card
            itemBuilder: (context, index) {
              // First item is always Add Card
              if (index == 0) {
                return AddBookCard();
              }

              // Books start from index 1
              final book = books[index - 1];
              return BookCard(
                book: book,
                onEdit: () => _showEditBottomSheet(book),
              );
            },
          );
        },
      ),
    );
  }

  void _showEditBottomSheet(Book book) {
    final pageController = TextEditingController(
      text: book.pagesRead.toString(),
    );

    String selectedStatus = book.readingStatus ?? 'Reading';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Update Reading Progress",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // Page Input
                  TextField(
                    controller: pageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Current Page",
                      labelStyle: TextStyle(color: Colors.black),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Save Button
                  ElevatedButton(
                    onPressed: () async {
                      int newPage = int.tryParse(pageController.text) ?? 0;

                      if (newPage > book.pages) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Page cannot exceed ${book.pages}"),
                          ),
                        );
                        return;
                      }

                      try {
                        // Update in Supabase
                        await _bookDb.updateBookProgress(book.id, newPage);

                        // Update status if changed
                        if (selectedStatus != book.readingStatus) {
                          await _bookDb.updateBookFields(book.id, {
                            'reading_status': selectedStatus,
                          });
                        }

                        Navigator.pop(context);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('✅ Progress updated!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('❌ Error updating progress'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF6C5F8D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Save Changes",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onEdit;

  const BookCard({super.key, required this.book, required this.onEdit});

  // Calculate days since started
  int _calculateDays() {
    if (book.startDate == null) return 0;
    try {
      final startDate = DateTime.parse(book.startDate!);
      final now = DateTime.now();
      return now.difference(startDate).inDays;
    } catch (e) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Convert Book to Map for compatibility with detail screen
    final bookMap = {
      'title': book.name,
      'author': book.author,
      'genre': book.genre.isNotEmpty ? book.genre.first : 'Unknown',
      'description': book.description,
      'day': 'Day ${_calculateDays()}',
      'currentPage': book.pagesRead,
      'totalPages': book.pages,
      'date': book.startDate ?? 'Not set',
      'status': book.readingStatus ?? 'Reading',
      'coverImage': book.imageURL,
      'isAddCard': false,
    };

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailScreen(book: bookMap),
          ),
        );
      },
      child: Container(
        width: 320,
        margin: EdgeInsets.only(right: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Day ${_calculateDays()}',
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFEDDEE5),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "p. ${book.pagesRead}",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFEDDEE5),
                      ),
                    ),
                    Text(
                      "/${book.pages}",
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFFEDDEE5),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 4),
                  ],
                ),
              ],
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 320,
                  height: 200,
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(80),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.name,
                        style: GoogleFonts.nunitoSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(width: 110),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                book.startDate ?? 'Not set',
                                style: GoogleFonts.hind(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFBB96C1),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                book.readingStatus ?? 'Reading',
                                style: GoogleFonts.hind(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFBB96C1),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.chat,
                                    size: 20,
                                    color: Colors.grey[700],
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "No notes",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 16,
                  top: 80,
                  child: Container(
                    width: 90,
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: book.imageURL.isNotEmpty
                          ? Image.network(
                              book.imageURL,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                //print("Image error: $error");
                                return Container(
                                  color: Colors.grey[300],
                                  child: Icon(
                                    Icons.book,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.book,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 15,
                    width: 320,
                    decoration: BoxDecoration(
                      color: const Color(0xFFBB96C1),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: -6,
                  right: 0,
                  left: 0,
                  child: Center(
                    child: Icon(
                      Icons.bookmark,
                      size: 42,
                      color: Color(0xFFEDDEE5),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -16,
                  right: 27,
                  child: Container(
                    width: 138,
                    height: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Color(0xFF9992BF),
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
                                    ReadingTimerScreen(book: bookMap),
                              ),
                            );
                          },
                          icon: Icon(Icons.play_circle_fill),
                          color: Colors.grey[400],
                          iconSize: 40,
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(),
                        ),
                        SizedBox(width: 8),
                        Container(height: 24, width: 2, color: Colors.grey),
                        SizedBox(width: 8),
                        IconButton(
                          onPressed: onEdit,
                          icon: Icon(Icons.edit),
                          color: Colors.grey[400],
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
          ],
        ),
      ),
    );
  }
}
