import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DailyStatisticsCard extends StatelessWidget {
  const DailyStatisticsCard({super.key});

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
                'Daily Statistics',
                style: GoogleFonts.nunitoSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBB96C1),
                ),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.file_copy_outlined,
                    size: 20,
                    color: Color(0xFFD3D0E5),
                  ),
                  SizedBox(width: 4),
                  Text(
                    'There are no read records',
                    style: GoogleFonts.nunitoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFD3D0E5),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFFB9A6D3), width: 2),
                ),
                child: Center(
                  child: Text(
                    '0%',
                    style: TextStyle(fontSize: 12, color: Color(0xFFB9A6D3)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
