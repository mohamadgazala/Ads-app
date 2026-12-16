import 'package:Ads_app/features/main/bottom_nav_item.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/features/main/widgets/custom_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  BottomNavItem _currentItem = BottomNavItem.home;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentItem.index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTap(BottomNavItem item) {
    setState(() => _currentItem = item);
    _pageController.animateToPage(
      item.index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appColors.backgroundSoft,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: BottomNavItem.values.map((item) => item.screen).toList(),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentItem: _currentItem,
        onTap: _onItemTap,
      ),
    );
  }
}
