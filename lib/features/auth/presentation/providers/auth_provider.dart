import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:siguler/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:siguler/features/auth/domain/repositories/auth_repository.dart';
import 'package:siguler/shared/models/user_model.dart';
import 'package:siguler/shared/providers/supabase_provider.dart';
import 'package:siguler/features/auth/presentation/providers/google_signin_provider.dart';

part 'auth_provider.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final client = ref.watch(supabaseClientProvider);
  final googleSignIn = ref.watch(googleSignInProvider);
  return AuthRepositoryImpl(client, googleSignIn);
}

@riverpod
Stream<UserModel?> authState(AuthStateRef ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}
