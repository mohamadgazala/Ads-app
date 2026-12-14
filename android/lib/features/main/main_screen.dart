import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/enums/bottom_nav_item.dart';
import 'package:Ads_app/shared/widget/custom_bottom_navigation_bar.dart';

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
    setState(() {
      _currentItem = item;
    });
    _pageController.animateToPage(
      item.index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  //? اذا بدي يصير سحب بفعلها مشان يعرف البار انا عند اي شاشة
  // void _onPageChanged(int index) {
  //   setState(() {
  //     _currentItem = BottomNavItem.values[index];
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ofwhite,
      body: PageView(
        controller: _pageController,
        //onPageChanged: _onPageChanged,
        physics: const NeverScrollableScrollPhysics(),
        children: BottomNavItem.values.map((item) => item.screen).toList(),
      ),
      bottomNavigationBar: CustombottomNavigationBar(
        currentItem: _currentItem,
        onTap: _onItemTap,
      ),
    );
  }
}
