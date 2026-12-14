import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SaveButton extends StatelessWidget {
  final bool isSaved;
  final VoidCallback onTap;

  const SaveButton({super.key, required this.isSaved, required this.onTap});

  // رسمة الأيقونة، ومنعبيها إذا الإعلان محفوظ
  static const String _path =
      'M12.208 18.5279L7.25173 22.2382C7.01683 22.414 6.73766 22.521 6.4454 22.5472C6.15315 22.5734 5.85939 22.5177 5.59699 22.3864C5.33459 22.2551 5.11392 22.0533 4.95966 21.8037C4.80541 21.5541 4.72367 21.2665 4.72363 20.9731V6.21806C4.72363 5.37968 5.05664 4.57563 5.64944 3.98275C6.24224 3.38988 7.04625 3.05675 7.88466 3.05664H18.4232C19.2616 3.05675 20.0656 3.38988 20.6584 3.98275C21.2512 4.57563 21.5842 5.37968 21.5842 6.21806V20.9727C21.5842 21.2661 21.5024 21.5537 21.3482 21.8033C21.1939 22.0529 20.9733 22.2547 20.7109 22.386C20.4485 22.5173 20.1547 22.573 19.8625 22.5468C19.5702 22.5206 19.291 22.4136 19.0561 22.2377L14.1027 18.5279C13.8293 18.3231 13.4969 18.2125 13.1554 18.2125C12.8138 18.2125 12.4814 18.3231 12.208 18.5279Z';

  @override
  Widget build(BuildContext context) {
    final fill = isSaved ? 'black' : 'none';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w(context),
        height: 40.w(context),
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
        ),
        child: SvgPicture.string(
          '<svg viewBox="0 0 26 26" xmlns="http://www.w3.org/2000/svg">'
          '<path d="$_path" fill="$fill" stroke="black" stroke-width="1.5" '
          'stroke-linecap="round" stroke-linejoin="round"/></svg>',
          width: 24.w(context),
          height: 24.w(context),
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
