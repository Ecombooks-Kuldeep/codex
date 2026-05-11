abstract class AuthRepository {
  Future<void> signInWithGoogle();
  Future<void> signInAnonymously();
  Future<void> verifyPhoneNumber(String phoneNumber);
  Future<void> signOut();
}
