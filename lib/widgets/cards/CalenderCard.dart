import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Calendercard extends StatelessWidget {
  const Calendercard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Book Calender',
                style: GoogleFonts.nunitoSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBB96C1),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'How much have you read this month?',
                style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFD3D0E5),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: -4,
            right: -4,
            child: Transform.rotate(
              angle: -0.45,
              child: Icon(
                Icons.calendar_view_month_outlined,
                size: 60,
                color: Color(0xFFD3D0E5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
