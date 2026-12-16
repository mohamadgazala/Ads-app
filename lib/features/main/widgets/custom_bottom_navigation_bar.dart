import 'package:Ads_app/features/main/bottom_nav_item.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final BottomNavItem currentItem;
  final ValueChanged<BottomNavItem> onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentItem,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      height: 85.h(context),
      child: Row(
        children: BottomNavItem.values.map((item) {
          final isSelected = item == currentItem;
          return Expanded(
            child: InkWell(
              onTap: () => onTap(item),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 30.w(context),
                    height: 30.h(context),
                    child: isSelected ? item.activeIcon : item.icon,
                  ),
                  SizedBox(height: 4.h(context)),
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 10.sp(context),
                      color: isSelected ? colors.accent : colors.textSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
