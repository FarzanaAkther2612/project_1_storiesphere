import 'package:flutter/material.dart';
import 'package:storiesphere/config/supabase_config.dart';
import 'package:storiesphere/pages/auth_wrapper.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:storiesphere/theme/darkmode.dart';
import 'package:storiesphere/theme/lightmode.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
  );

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
      home: PagesOverlay(),
    );
  }
}
