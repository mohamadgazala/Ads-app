import 'package:Ads_app/core/Style/app_text_style.dart';
import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/search/secrch_widget.dart/adscardinserch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: searchController,
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SafeArea(
            child: SingleChildScrollView(
              controller: controller.scrollController,
              child: Column(
                children: [
                  SizedBox(
                    width: 354.w(context),
                    height: 45.h(context),
                    child: TextFormField(
                      controller: controller.searchfildcontroller,
                      onChanged: (_) => controller.onSearchChanged(),
                      //  onChanged: (value) => controller.searchText.value = value,
                      decoration: InputDecoration(
                        hintText: translation('search_any_think_you_want'),
                        hintStyle: AppTextStyle.s12_w400(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r(context)),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Color(0xffF3F4F5),
                        prefixIcon: Padding(
                          padding: EdgeInsets.all(8.0.r(context)),
                          child: Image.asset(
                            'assets/images/Page-1.png',
                            width: 23.r(context),
                            height: 23.r(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Obx(
                    () => GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      padding: EdgeInsetsDirectional.only(end: 20.w(context)),
                      mainAxisSpacing: 20.w(context),
                      crossAxisSpacing: 20.w(context),
                      children: controller.adsList.map<Widget>((ad) {
                        return GestureDetector(
                          onTap: () {},
                          child: AdsCardInSearch(
                            imagepath: ad.thumbnailUrl,
                            title: ad.title,
                            price: ad.price,
                            currency: ad.currency,
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  Obx(
                    () => controller.adsloding
                        ? const Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(),
                          )
                        : const SizedBox(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
