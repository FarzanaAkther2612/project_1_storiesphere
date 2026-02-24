import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Check if user is logged in
  bool get isLoggedIn => currentUser != null;

  // Auth state changes stream
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  // Sign up with email and password
  Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name, // Store name in user metadata
        },
      );

      if (response.user != null) {
        // Create user profile in database
        await _createUserProfile(response.user!.id, name, email);

        return {'success': true, 'message': 'Account created successfully!'};
      } else {
        return {'success': false, 'message': 'Failed to create account'};
      }
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Sign in with email and password
  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        return {'success': true, 'message': 'Logged in successfully!'};
      } else {
        return {'success': false, 'message': 'Invalid credentials'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Invalid email or password'};
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Create user profile in database
  Future<void> _createUserProfile(
    String userId,
    String name,
    String email,
  ) async {
    await _supabase.from('users').insert({
      'id': userId,
      'name': name,
      'email': email,
      'created_at': DateTime.now().toIso8601String(),
      'total_books_read': 0,
      'currently_reading': 0,
    });
  }

  // Get user profile
  Future<Map<String, dynamic>?> getUserProfile() async {
    if (currentUser == null) return null;

    final response = await _supabase
        .from('users')
        .select()
        .eq('id', currentUser!.id)
        .single();

    return response;
  }

  // Reset password
  Future<Map<String, dynamic>> resetPassword(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
      return {'success': true, 'message': 'Password reset email sent!'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}
