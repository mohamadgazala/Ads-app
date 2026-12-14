import 'package:flutter/material.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add/add_screen.dart';
import 'package:Ads_app/features/home/home_screen.dart';
import 'package:Ads_app/features/messages/masseg_screen.dart';
import 'package:Ads_app/features/profile/profile_screen.dart';
import 'package:Ads_app/features/saved/saved_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum BottomNavItem {
  profil,
  save,
  add,
  masseg,
  home;

  Widget get icon {
    switch (this) {
      case BottomNavItem.home:
        return Image.asset('assets/images/mainImages/home-svgrepo.png');
      case BottomNavItem.masseg:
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
      case BottomNavItem.save:
        return Image.asset('assets/images/mainImages/favorite-svgrepo.png');

      case BottomNavItem.profil:
        return Image.asset('assets/images/mainImages/user-svgrepo.png');
    }
  }

  Widget get activeIcon {
    switch (this) {
      case BottomNavItem.home:
        return SvgPicture.asset(
          'assets/images/mainImages/home-2-svgrepo-com (1) 1.svg',
        );
      case BottomNavItem.masseg:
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
      case BottomNavItem.save:
        return SvgPicture.asset(
          'assets/images/mainImages/favorite-svgrepo-com (2) 1.svg',
        );

      case BottomNavItem.profil:
        return SvgPicture.asset(
          'assets/images/mainImages/user-svgrepo-com 1.svg',
        );
    }
  }

  String get title {
    switch (this) {
      case BottomNavItem.home:
        return translation('nav_home');
      case BottomNavItem.masseg:
        return translation('nav_messages');
      case BottomNavItem.add:
        return translation('nav_add');
      case BottomNavItem.save:
        return translation('nav_saved');

      case BottomNavItem.profil:
        return translation('nav_profile');
    }
  }

  Widget get screen {
    switch (this) {
      case BottomNavItem.home:
        return HomeScreen();

      case BottomNavItem.masseg:
        return MassegScreen();

      case BottomNavItem.add:
        return AddScreen();

      case BottomNavItem.save:
        return SavedScreen();

      case BottomNavItem.profil:
        return ProfileScreen();
    }
  }
}
