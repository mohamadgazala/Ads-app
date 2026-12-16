import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add/add_screen.dart';
import 'package:Ads_app/features/home/home_screen.dart';
import 'package:Ads_app/features/messages/messages_screen.dart';
import 'package:Ads_app/features/profile/profile_screen.dart';
import 'package:Ads_app/features/saved/saved_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum BottomNavItem {
  profile,
  saved,
  add,
  messages,
  home;

  Widget get icon {
    switch (this) {
      case BottomNavItem.home:
        return Image.asset('assets/images/mainImages/home-svgrepo.png');
      case BottomNavItem.messages:
        return Image.asset(
          'assets/images/mainImages/message-pending-svgrepo.png',
        );
      case BottomNavItem.add:
        return Stack(
          alignment: Alignment.center,
          children: [
            Image.asset('assets/images/mainImages/Ellipse.png'),
            Image.asset('assets/images/mainImages/add-plus-svgrepo.png'),
          ],
        );
      case BottomNavItem.saved:
        return Image.asset('assets/images/mainImages/favorite-svgrepo.png');
      case BottomNavItem.profile:
        return Image.asset('assets/images/mainImages/user-svgrepo.png');
    }
  }

  Widget get activeIcon {
    switch (this) {
      case BottomNavItem.home:
        return SvgPicture.asset(
          'assets/images/mainImages/home-2-svgrepo-com (1) 1.svg',
        );
      case BottomNavItem.messages:
        return SvgPicture.asset(
          'assets/images/mainImages/message-2-pending-svgrepo-com 1.svg',
        );
      case BottomNavItem.add:
        return Stack(
          alignment: Alignment.center,
          children: [
            Image.asset('assets/images/mainImages/Ellipse.png'),
            Image.asset('assets/images/mainImages/add-plus-svgrepo.png'),
          ],
        );
      case BottomNavItem.saved:
        return SvgPicture.asset(
          'assets/images/mainImages/favorite-svgrepo-com (2) 1.svg',
        );
      case BottomNavItem.profile:
        return SvgPicture.asset(
          'assets/images/mainImages/user-svgrepo-com 1.svg',
        );
    }
  }

  String get title {
    switch (this) {
      case BottomNavItem.home:
        return translation('nav_home');
      case BottomNavItem.messages:
        return translation('nav_messages');
      case BottomNavItem.add:
        return translation('nav_add');
      case BottomNavItem.saved:
        return translation('nav_saved');
      case BottomNavItem.profile:
        return translation('nav_profile');
    }
  }

  Widget get screen {
    switch (this) {
      case BottomNavItem.home:
        return const HomeScreen();
      case BottomNavItem.messages:
        return MessagesScreen();
      case BottomNavItem.add:
        return const AddScreen();
      case BottomNavItem.saved:
        return const SavedScreen();
      case BottomNavItem.profile:
        return const ProfileScreen();
    }
  }
}
