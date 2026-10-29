import 'dart:async';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/services/local_storage_service.dart';
import 'package:Ads_app/data/model/apis/notification_model.dart';
import 'package:Ads_app/data/repository/notification_repository.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class NotificationService {
  final NotificationRepository notificationRepository;
  final LocalStorageService storage;
  RxInt cnt = 0.obs;
  static late String fcmToken;

  StreamController<NotificationModel> notifcationStream =
      StreamController<NotificationModel>.broadcast();

  NotificationService({
    required this.notificationRepository,
    required this.storage,
  }) {
    onInit();
  }

  Future<void> onInit() async {
    if (GetPlatform.isIOS) {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        await registerdFCMToken();
      } else {
        return;
      }
    } else {
      await registerdFCMToken();
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      NotificationModel model = NotificationModel.fromJson(message.data);
      handelNotification(
        model: model,

        notificationTitle: message.notification?.title,
        notificationBody: message.notification?.body,
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      NotificationModel model = NotificationModel.fromJson(message.data);
      handelNotification(
        model: model,

        notificationTitle: message.notification?.title,
        notificationBody: message.notification?.body,
      );
    });
  }

  Future<void> registerdFCMToken() async {
    if (!localStorageService.getLoggedIn()) return;
    fcmToken = await FirebaseMessaging.instance.getToken() ?? "";

    notificationRepository.registerDevice(
      token: fcmToken,
      platform: GetPlatform.isIOS ? 'ios' : 'android',
    );

    // notificationRepository.registerFCMToken(fcmToken: fcmToken);

    // FirebaseMessaging.instance.onTokenRefresh
    //     .listen((fcmToken) {
    //       //! -- Call api that register fcm token ---
    //       // TODO: If necessary send token to application server.
    //       notificationRepository.registerFCMToken(fcmToken: fcmToken);

    //       // Note: This callback is fired at each app startup and whenever a new
    //       // token is generated.
    //     })
    //     .onError((err) {
    //       // Error getting token.
    //     });
  }

  void handelNotification({
    required NotificationModel model,

    String? notificationTitle,
    String? notificationBody,
  }) {
    cnt++;
    notifcationStream.add(model);

    //!for Ex
    // if (model.notifctionType == 'OrderUpdated') {
    //   Get.to('orderDetais');
    // }
  }
}
