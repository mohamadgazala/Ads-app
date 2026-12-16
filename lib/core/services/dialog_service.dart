import 'package:Ads_app/core/services/navigation_service.dart';
import 'package:Ads_app/core/theme/app_colors.dart';
import 'package:Ads_app/core/theme/app_text_styles.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

/// خيار عام لقوائم الاختيار السفلية (BottomSheet).
class SheetOption<T> {
  const SheetOption({
    required this.value,
    required this.label,
    this.isSelected = false,
    this.leading,
  });

  final T value;
  final String label;
  final bool isSelected;
  final Widget? leading;
}

/// خدمة موحدة للـ Dialogs والـ BottomSheets بدل Get.dialog و Get.bottomSheet.
class DialogService {
  BuildContext? get _context => NavigationService.navigatorKey.currentContext;

  Future<T?> showCustomDialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    final ctx = _context;
    if (ctx == null) return Future.value(null);
    return showDialog<T>(
      context: ctx,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }

  Future<T?> showCustomBottomSheet<T>({
    required WidgetBuilder builder,
    bool isScrollControlled = false,
  }) {
    final ctx = _context;
    if (ctx == null) return Future.value(null);
    return showModalBottomSheet<T>(
      context: ctx,
      isScrollControlled: isScrollControlled,
      backgroundColor: ctx.appColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: builder,
    );
  }

  /// قائمة اختيارات سفلية موحدة (تُستخدم لاختيار المحافظة، اللغة، مصدر الصورة...)
  Future<T?> showOptionsSheet<T>({
    required String title,
    required List<SheetOption<T>> options,
  }) {
    return showCustomBottomSheet<T>(
      builder: (sheetCtx) {
        final colors = sheetCtx.appColors;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.s16_w700(color: colors.textPrimary),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: options.length,
                    separatorBuilder: (_, __) =>
                        Divider(color: colors.divider, height: 1),
                    itemBuilder: (_, index) {
                      final opt = options[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: opt.leading,
                        title: Text(
                          opt.label,
                          style: AppTextStyle.s14_w500(
                            color: colors.textPrimary,
                          ),
                        ),
                        trailing: opt.isSelected
                            ? Icon(Icons.check, color: colors.accent)
                            : null,
                        onTap: () => Navigator.of(sheetCtx).pop(opt.value),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// دايالوج تأكيد عام (مثل تسجيل الخروج أو حذف الحساب)
  Future<bool> showConfirmationDialog({
    required String title,
    required String body,
    required String confirmText,
    required String cancelText,
    Widget? icon,
    Color confirmColor = AppColors.primary,
  }) async {
    final result = await showCustomDialog<bool>(
      builder: (dialogCtx) {
        final colors = dialogCtx.appColors;
        return Dialog(
          backgroundColor: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: confirmColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Center(child: icon),
                  ),
                  const SizedBox(height: 16),
                ],
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s16_w700(color: colors.textPrimary),
                ),
                const SizedBox(height: 10),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  maxLines: 6,
                  style: AppTextStyle.s12_w400(color: colors.textSecondary),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: confirmColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            confirmText,
                            style: AppTextStyle.s14_w500(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(false),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: colors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            cancelText,
                            style: AppTextStyle.s14_w500(
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    return result ?? false;
  }
}
