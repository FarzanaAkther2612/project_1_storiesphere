import 'package:flutter/material.dart';
import 'package:storiesphere/pages/Registrationpage.dart';
import 'package:storiesphere/pages/bookdetail.dart';
import 'package:storiesphere/pages/bookshelf.dart';
import 'package:storiesphere/pages/edit_profile.dart';
import 'package:storiesphere/pages/loginpage.dart';
import 'package:storiesphere/pages/profile.dart';
import 'package:storiesphere/pages/homepage.dart';
import 'package:storiesphere/pages/loginpage.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:storiesphere/pages/search_page.dart';
import 'package:storiesphere/theme/darkmode.dart';
import 'package:storiesphere/theme/lightmode.dart';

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

      home: SearchPage(),
    );
  }
}
