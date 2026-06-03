import 'package:siguler/shared/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel?> getCurrentUser();
  Future<void> signIn(String email, String password);
  Future<void> signInWithGoogle();
  Future<void> signUp(String email, String password, Map<String, dynamic> metadata);
  Future<void> signOut();
  Stream<UserModel?> authStateChanges();
}
