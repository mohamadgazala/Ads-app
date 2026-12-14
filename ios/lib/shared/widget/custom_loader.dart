import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

void customLoader() => BotToast.showCustomLoading(
  toastBuilder: (cancelFunc) => Builder(
    builder: (context) => Container(
      height: 75.h(context),
      width: 75.w(context),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10.r(context)),
      ),
      child: SpinKitDualRing(color: AppColors.secondary),
    ),
  ),
  crossPage: true,
  align: Alignment.center,
);
