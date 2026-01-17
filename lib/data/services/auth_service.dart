import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Logika Login menggunakan Email & Password 
  Future<AuthResponse> signIn(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Mengambil role_id dari table public.users 
  Future<int?> getUserRole(String userId) async {
    final response = await _supabase
        .from('users')
        .select('role_id')
        .eq('userid', userId)
        .single();
    return response['role_id'] as int?;
  }

  // Logika Logout [cite: 14]
  Future<void> signOut() async => await _supabase.auth.signOut();
}