import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key, required Map<String, dynamic> book});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 250,
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(80),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                book['day'],
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFEDDEE5),
                ),
              ),
              Row(
                children: [
                  Text(
                    book['pages'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFEDDEE5),
                    ),
                  ),
                  Text(
                    book['totalpages'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFEDDEE5),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.edit, size: 16, color: Color(0xFFEDDEE5)),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),

          Text(
            book['title'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
