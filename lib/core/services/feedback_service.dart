import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widgets/custom_loader.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';

/// خدمة موحدة للتنبيهات (Snackbar) والتحميل الكامل (Loader) بدل Get.snackbar.
/// لو غيرت State Management مستقبلاً، ما رح يتأثر أي ViewModel.
class FeedbackService {
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  void showError(String message, {String? title}) {
    _showSnackBar(
      title: title ?? translation('error_title'),
      message: message,
      backgroundColor: AppColors.red,
      icon: Icons.error_outline,
    );
  }

  void showSuccess(String message, {String? title}) {
    _showSnackBar(
      title: title ?? translation('success_title'),
      message: message,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle_outline,
    );
  }

  void showInfo(String message, {String? title}) {
    _showSnackBar(
      title: title,
      message: message,
      backgroundColor: AppColors.primary,
      icon: Icons.info_outline,
    );
  }

  void _showSnackBar({
    String? title,
    required String message,
    required Color backgroundColor,
    required IconData icon,
  }) {
    final messenger = scaffoldMessengerKey.currentState;
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: backgroundColor,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 3),
          content: Row(
            children: [
              Icon(icon, color: AppColors.white, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title != null && title.isNotEmpty)
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          fontSize: 13,
                        ),
                      ),
                    Text(
                      message,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }

  void showFullLoading() => customLoader();

  void hideFullLoading() => BotToast.closeAllLoading();
}
