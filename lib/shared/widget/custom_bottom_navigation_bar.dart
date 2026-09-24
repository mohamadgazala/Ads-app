import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/enums/bottom_nav_item.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';

class CustombottomNavigationBar extends StatelessWidget {
  final BottomNavItem currentItem;
  final Function(BottomNavItem) onTap;

  const CustombottomNavigationBar({
    super.key,
    required this.currentItem,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      height: 85.h(context),
      child: Row(
        children: BottomNavItem.values.map((item) {
          final bool isSelected = item == currentItem;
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
                      color: isSelected ? AppColors.primary : null,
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
