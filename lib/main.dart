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
import 'package:storiesphere/config/supabase_config.dart';
import 'package:storiesphere/pages/auth_wrapper.dart';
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
