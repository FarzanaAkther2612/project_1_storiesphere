import 'package:flutter/material.dart';

class SearchFilter extends StatelessWidget {
    final IconData iconName;
    final VoidCallback onPressed;

  const SearchFilter({super.key, required this.iconName, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
                onPressed: onPressed, 
                icon: Icon(iconName),
                iconSize: 30.0,
                color: Theme.of(context).colorScheme.primary,
                style: IconButton.styleFrom(
                  elevation: 5.0,
                  backgroundColor: const Color.fromARGB(200, 255, 255, 255),
                  shadowColor: Colors.black54,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  )
                )
                );
  }
}