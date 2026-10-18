import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  Future<String?> signInAndGetIdToken() async {
    try {
      final account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } catch (e) {
      print('Google Sign-In Error: $e');
      return null;
    }
  }
}
