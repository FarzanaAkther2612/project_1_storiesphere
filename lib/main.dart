import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:storiesphere/overlay.dart';
import 'package:storiesphere/theme_provider.dart';
import 'package:storiesphere/theme_provider.dart';
import 'package:storiesphere/theme.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
     )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: PagesOverlay(),
    );
  }
}