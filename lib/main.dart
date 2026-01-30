import 'package:flutter/material.dart';
import 'package:storiesphere/overlay.dart';
import 'package:storiesphere/theme.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      home: PagesOverlay(),
    );
  }
}