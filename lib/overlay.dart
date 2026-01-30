import 'package:flutter/material.dart';
import 'package:storiesphere/pages/analytics.dart';
import 'package:storiesphere/pages/bookshelf.dart';
import 'package:storiesphere/pages/homepage.dart';
import 'package:storiesphere/pages/profile.dart';

class PagesOverlay extends StatefulWidget {
  const PagesOverlay({super.key});

  @override
  State<PagesOverlay> createState() => PagesOverlayState();
}

class PagesOverlayState extends State<PagesOverlay> {

  int _selectedIndex = 0;

  void _navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    Homepage(),
    AnalyticsPage(),
    BookshelfPage(),
    ProfilePage(),

  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Storiesphere'), centerTitle: true,),

      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.library_books), label: 'Shelf'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
      ),

    );
  }
}