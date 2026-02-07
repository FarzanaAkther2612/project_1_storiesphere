import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final icons = [
      Icons.menu_book_rounded,
      Icons.pie_chart_rounded,
      Icons.book_rounded,
      Icons.person_rounded,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          icons.length,
          (index) => GestureDetector(
            onTap: () => onTap(index),
            child: selectedIndex == index
                ? Container(
                    height: 48,
                    width: 48,
                    decoration: const BoxDecoration(
                      color: Color(0xFFA79AC8),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icons[index],
                      color: Colors.grey[700],
                      size: 30,
                    ),
                  )
                : Icon(icons[index], color: Colors.grey[700], size: 30),
          ),
        ),
      ),
    );
  }
}
