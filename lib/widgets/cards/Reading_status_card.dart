import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReadingStatusCard extends StatelessWidget {
  final List<String> bookCovers = [
    'assets/images/secret_garden.png',
    'assets/images/harry_potter.png',
    'assets/images/kite_runner.png',
    'assets/images/dracula.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'You are reading ${bookCovers.length} books.',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color(0xFFBB96C1),
              ),
            ),
          ),
          StackedBookCoversSimple(bookCovers: bookCovers),
        ],
      ),
    );
  }
}

class StackedBookCoversSimple extends StatelessWidget {
  final List<String> bookCovers;

  const StackedBookCoversSimple({required this.bookCovers});

  @override
  Widget build(BuildContext context) {
    int count = bookCovers.length > 4 ? 4 : bookCovers.length;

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
                  backgroundImage: AssetImage(bookCovers[i]),
                  onBackgroundImageError: (_, __) {},
                  backgroundColor: Colors.grey[300],
                  //child: Icon(Icons.book, size: 18, color: Colors.grey),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
