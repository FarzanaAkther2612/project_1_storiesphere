import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Bookstoread extends StatelessWidget {
  const Bookstoread({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Stack(
            alignment: AlignmentGeometry.centerLeft,
            children: [
              Positioned(
                bottom: 5,
                left: -6,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.75,
                  height: 15,
                  color: Color(0xFFC3A8CC),
                ),
              ),

              Text(
                'Books to read later',
                style: GoogleFonts.hind(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6C5F8D),
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              4,
              (index) => Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.add, color: Color(0xFFD3D0E5), size: 45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
