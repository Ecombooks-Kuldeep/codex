import 'package:astro_numina/features/auth/domain/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth, this._googleSignIn);
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  @override
  Future<void> signInWithGoogle() async {
    final account = await _googleSignIn.signIn();
    if (account == null) return;
    final token = await account.authentication;
    final credential = GoogleAuthProvider.credential(accessToken: token.accessToken, idToken: token.idToken);
    await _auth.signInWithCredential(credential);
  }

  @override
  Future<void> signInAnonymously() => _auth.signInAnonymously().then((_) {});

  @override
  Future<void> verifyPhoneNumber(String phoneNumber) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (credential) => _auth.signInWithCredential(credential),
      verificationFailed: (error) => throw error,
      codeSent: (_, __) {},
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  @override
  Future<void> signOut() => _auth.signOut();
}
