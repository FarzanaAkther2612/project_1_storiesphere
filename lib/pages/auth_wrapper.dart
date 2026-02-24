import 'package:flutter/material.dart';
import 'package:storiesphere/pages/loginpage.dart';
import 'package:storiesphere/pages/overlay.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'homepage.dart';

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final session = snapshot.data!.session;

          if (session != null) {
            return PagesOverlay();
          }
        }

        return Loginpage();
      },
    );
  }
}
