import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthDatasource {
  SupabaseClient supabase = Supabase.instance.client;

  SupabaseAuthDatasource(this.supabase);

  Future<AuthResponse> signInWithEmailAndPass(String email, String password) async {
    return await supabase.auth.signInWithPassword(email: email, password: password,);
  }

  Future<AuthResponse> signUpWithEmailAndPass(String email, String password) async {
    return await supabase.auth.signUp(email: email, password: password,);
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  User? getCurrentUser() {
    return supabase.auth.currentUser;
  }

  Stream<AuthState> get authStateChanges => supabase.auth.onAuthStateChange;
}