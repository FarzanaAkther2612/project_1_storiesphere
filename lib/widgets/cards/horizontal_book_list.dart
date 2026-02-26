import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:storiesphere/pages/BookDetailScreen.dart';
import 'package:storiesphere/pages/reading_timer_screen.dart';
import '../cards/add_book_card.dart';

class HorizontalBookList extends StatefulWidget {
  @override
  State<HorizontalBookList> createState() => _HorizontalBookListState();
}

class _HorizontalBookListState extends State<HorizontalBookList> {
  final List<Map<String, dynamic>> books = [
    {
      'title': 'Add a book',
      'subtitle': 'Is there a book you are reading?',
      'isAddCard': true,
    },
    {
      'title': 'The Secret Garden',
      'author': 'Frances Hodgson Burnett',
      'genre': 'Children\'s Classics',
      'description':
          'In a house full of sadness and secrets, can young, orphaned Mary find happiness?Mary Lennox, a spoiled, ill-tempered, and unhealthy child, comes to live with her reclusive uncle in Misselthwaite Manor on England’s Yorkshire moors after the death of her parents. There she meets a hearty housekeeper and her spirited brother, a dour gardener, a cheerful robin, and her wilful, hysterical, and sickly cousin, Master Colin, whose wails she hears echoing through the house at night.With the help of the robin, Mary finds the door to a secret garden, neglected and hidden for years. When she decides to restore the garden in secret, the story becomes a charming journey into the places of the heart, where faith restores health, flowers refresh the spirit, and the magic of the garden, coming to life anew, brings health to Colin and happiness to Mary.',
      'day': 'Day 12',
      'currentPage': 143,
      'totalPages': 260,
      'date': '03/09/25',
      'status': 'First reading',
      'coverImage': 'assets/images/secret_garden.png',
      'isAddCard': false,
    },
    {
      'title': 'Harry Potter and\nthe Goblet of Fire',
      'description':
          'Harry Potter and the Goblet of Fire is the fourth novel in the Harry Potter series. The story follows Harry in his fourth year at Hogwarts as he is mysteriously entered into the dangerous Triwizard Tournament, even though he is underage.',
      'author': 'J.K. Rowling',
      'genre': 'Fantasy Fiction',
      'day': 'Day 15',
      'currentPage': 230,
      'totalPages': 287,
      'date': '20/05/25',
      'status': 'First reading',
      'coverImage': 'assets/images/harry_potter.png',
      'isAddCard': false,
    },
    {
      'title': 'The Kite Runner',
      'day': 'Day 8',
      'currentPage': 101,
      'totalPages': 275,
      'date': '14/10/23',
      'status': 'First reading',
      'coverImage': 'assets/images/kite_runner.png',
      'isAddCard': false,
    },
    {
      'title': 'Dracula',
      'day': 'Day 23',
      'currentPage': 295,
      'totalPages': 310,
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
            return BookCard(
              book: book,
              onEdit: () => _showEditBottomSheet(index),
            );
          }
        },
      ),
    );
  }

  void _showEditBottomSheet(int index) {
    final book = books[index];

    final pageController = TextEditingController(
      text: book['currentPage'].toString(),
    );

    String selectedStatus = book['status'];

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

                  /// Page Input
                  TextField(
                    controller: pageController,

                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Current Page",
                      labelStyle: TextStyle(color: Colors.black),

                      hintStyle: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.black54),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
                    items:
                        ["First reading", "Re-reading", "Completed", "On Hold"]
                            .map(
                              (status) => DropdownMenuItem(
                                value: status,
                                child: Text(status),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      setModalState(() {
                        selectedStatus = value!;
                      });
                    },
                    decoration: InputDecoration(
                      labelText: "Reading Status",
                      labelStyle: TextStyle(color: Colors.black),

                      hintStyle: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: Colors.black54),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () async {
                      int newPage = int.tryParse(pageController.text) ?? 0;

                      if (newPage > book['totalPages']) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Page cannot exceed ${book['totalPages']}",
                            ),
                          ),
                        );
                        return;
                      }

                      setState(() {
                        book['currentPage'] = newPage;
                        book['status'] = selectedStatus;
                      });

                      // TODO: Update in Supabase here
                      // await Supabase.instance.client
                      //     .from('books')
                      //     .update({
                      //       'current_page': newPage,
                      //       'status': selectedStatus,
                      //     })
                      //     .eq('id', book['id']);

                      Navigator.pop(context);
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
  final Map<String, dynamic> book;
  final VoidCallback onEdit;

  const BookCard({super.key, required this.book, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BookDetailScreen(book: book)),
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
                  book['day'],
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
                      "p. ${book['currentPage']}",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFEDDEE5),
                      ),
                    ),
                    Text(
                      "/${book['totalPages']}",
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
                        book['title'],
                        style: GoogleFonts.nunitoSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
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
                                book['date'],
                                style: GoogleFonts.hind(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFFBB96C1),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                book['status'],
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
                      image: DecorationImage(
                        image: AssetImage(book['coverImage']),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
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
                                    ReadingTimerScreen(book: book),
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
