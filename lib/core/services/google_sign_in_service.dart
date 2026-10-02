import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static const _webClientId = '654638949558-lm4p956t04pu1l6pb3lg195hb1pf6om9.apps.googleusercontent.com';

  bool _initialized = false;

  Future<void> _init() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(serverClientId: _webClientId);
    _initialized = true;
  }

  Future<String?> signInAndGetIdToken() async {
    try {
      await _init();
      final account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (e) {
      print('Google Sign-In failed: ${e.code}');
      return null;
    } catch (e) {
      print('Google Sign-In Error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _init();
    await GoogleSignIn.instance.signOut();
  }
}
// import 'package:get/get.dart';

// class AuthController extends GetxController {
//   final _googleService = GoogleAuthService();
//   final isLoading = false.obs;

//   Future<void> loginWithGoogle() async {
//     isLoading.value = true;
//     final idToken = await _googleService.signInAndGetIdToken();
//     isLoading.value = false;

//     if (idToken == null) {
//       Get.snackbar('خطأ', 'تم إلغاء تسجيل الدخول أو فشل');
//       return;
//     }

//     print('Google ID Token: $idToken');
//     // هون بتبعت idToken للـ repo/الباك اند ليتحقق منه ويرجعلك توكن التطبيق
//   }
// }