import 'package:notes/domain/entities/user.dart' as domain;
import 'package:notes/domain/repositories/user_repository.dart';
import 'package:notes/data/datasource/supabase_auth_datasource.dart';

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseAuthDatasource dataSource;

  SupabaseAuthRepository(this.dataSource);

  @override
  Stream<domain.User?> get authStateChanges {
    return dataSource.authStateChanges.map((authState) {
      final user = authState.session?.user;
      if (user != null) {
        return domain.User(id: user.id, email: user.email!);
      }
      return null;
    });
  }

  @override
  Future<domain.User?> getCurrentUser() async {
    final user = dataSource.getCurrentUser();
    if (user != null) {
      return domain.User(id: user.id, email: user.email!);
    }
    return null;
  }

  @override
  Future<domain.User?> signIn(String email, String password) async {
    try {
      final resp = await dataSource.signInWithEmailAndPass(email, password);
      if (resp.user != null) {
        return domain.User(
          id: resp.user!.id,
          email: resp.user!.email!,
        );
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    await dataSource.signOut();
  }

  @override
  Future<domain.User> signUp(String email, String password) async {
    final resp = await dataSource.signUpWithEmailAndPass(email, password);
    return domain.User(
      id: resp.user!.id,
      email: resp.user!.email!,
    );
  }
}
