import 'package:Ads_app/core/services/local_storage_service.dart';

/// مكان واحد لإنهاء جلسة المستخدم (تسجيل خروج / حذف حساب / انتهاء التوكن).
/// بيمسح التخزين المحلي وبينادي أي ViewModel مسجّل عنده ليفرّغ بياناته،
/// وهيك ما بتضل بيانات المستخدم القديم ظاهرة لما حدا ثاني يسجّل دخول.
class SessionService {
  SessionService({required this.storage});

  final LocalStorageService storage;
  final List<void Function()> _onClearListeners = [];

  void onClear(void Function() listener) => _onClearListeners.add(listener);

  Future<void> clear() async {
    await storage.clearSession();
    for (final listener in List.of(_onClearListeners)) {
      listener();
    }
  }
}
