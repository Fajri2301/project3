import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'google_signin_provider.g.dart';

@riverpod
GoogleSignIn googleSignIn(GoogleSignInRef ref) {
  return GoogleSignIn(
    serverClientId: '3107927448-4ktl12utnmodphv4gp9p26b7bcrk8q65.apps.googleusercontent.com',
  );
}
