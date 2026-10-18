import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/data/model/apis/adcardmodel.dart';
import 'package:Ads_app/features/home/home_widget/product_card.dart';
import 'package:flutter/material.dart';

class Adslist extends StatelessWidget {
  final bool isLoading;
  final List<AdCardModel> ads;
  const Adslist(BuildContext context, {super.key, required this.isLoading, required this.ads});

  @override
  Widget build(BuildContext context) {
    final height = 118.w(context);
    if (isLoading) {
      return SizedBox(
        height: height,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return SizedBox(
      height: height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: ads.length,
        itemBuilder: (context, index) {
          final ad = ads[index];
          return Padding(
            padding: EdgeInsetsDirectional.only(end: 27.w(context)),
            child: ProductCard(
              imageUrl: ad.thumbnailUrl,
              price: '${ad.price ?? ''} ${ad.currency ?? ''}',
              title: ad.title ?? '',
            ),
          );
        },
      ),
    );
  }
}
