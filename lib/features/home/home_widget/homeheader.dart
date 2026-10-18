import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class HomeHeader extends StatelessWidget {
  final String governorateName;
  final VoidCallback onGovernorateTap;
  final VoidCallback onSearchTap;
  final VoidCallback onNotificationTap;

  const HomeHeader({
    super.key,
    required this.governorateName,
    required this.onGovernorateTap,
    required this.onSearchTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20.r(context),
          // backgroundImage: AssetImage('assets/images/profile.png'),
        ),

        SizedBox(width: 15.w(context)),

        Expanded(
          child: Container(
            height: 40.w(context),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10.r(context),
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // الزر اللي كان دروب داون
                GestureDetector(
                  onTap: onGovernorateTap,
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/homeimages/location-pin-svgrepo (1) 1.png',
                        color: Colors.grey,
                        width: 20.w(context),
                        height: 20.h(context),
                      ),
                      SizedBox(width: 5.w(context)),
                      ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 70.w(context)),
                        child: Text(
                          governorateName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 11.sp(context),
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                    ],
                  ),
                ),

                Container(
                  height: 22.h(context),
                  width: 1.w(context),
                  color: AppColors.secondary,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                ),

                Expanded(
                  child: TextField(
                    readOnly: true,
                    onTap: onSearchTap,
                    decoration: InputDecoration(
                      hintText: translation('search_hint'),
                      hintStyle: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w400,
                        color: AppColors.secondary,
                        fontSize: 11.sp(context),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(width: 15.w(context)),

        Container(
          width: 40.w(context),
          height: 40.h(context),
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10.r(context),
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: Image.asset('assets/images/homeimages/notification 1.png'),
            color: Colors.black87,
            onPressed: onNotificationTap,
          ),
        ),
      ],
    );
  }
}