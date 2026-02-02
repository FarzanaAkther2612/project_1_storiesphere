import 'package:flutter/material.dart';
import 'package:storiesphere/overlay.dart';
import 'package:storiesphere/pages/Registrationpage.dart';
import 'package:storiesphere/pages/homepage.dart';
import 'package:storiesphere/pages/loginpage.dart';
import 'package:storiesphere/theme/darkmode.dart';
import 'package:storiesphere/theme/lightmode.dart';
import 'package:storiesphere/widgets/cards/add_book_card.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      darkTheme: darkMode,
      home: Homepage(),
    );
  }
}
