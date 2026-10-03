import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widget/product_card.dart';
import 'package:Ads_app/shared/widget/widgets.dart';
import 'package:location/location.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCity = 'city_homs';
  late List<String> cities;
  late Location location;

  @override
  void initState() {
    super.initState();
    cities = [
      translation('city_homs'),
      translation('city_damascus'),
      translation('city_aleppo'),
      translation('city_lattakia'),
      translation('city_hama'),
    ];
    selectedCity = translation('city_homs');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18.0,
                vertical: 8.0,
              ),
              child: Column(
                children: [
                  Row(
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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Image.asset(
                                'assets/images/homeimages/location-pin-svgrepo (1) 1.png',
                                color: Colors.grey,
                                width: 20.w(context),
                                height: 20.h(context),
                              ),

                              SizedBox(width: 5.w(context)),

                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedCity,
                                  icon: const Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey,
                                  ),
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 11.sp(context),
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w400,
                                  ),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      setState(() {
                                        selectedCity = newValue;
                                      });
                                    }
                                  },
                                  items: cities.map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                              ),

                              Container(
                                height: 22.h(context),
                                width: 1.w(context),
                                color: AppColors.secondary,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                              ),

                              Expanded(
                                child: TextField(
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
                          icon: Image.asset(
                            'assets/images/homeimages/notification 1.png',
                          ),
                          color: Colors.black87,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30.h(context)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          CategoryCard(
                            imagePath: 'assets/images/homeimages/images 2.png',
                            label: translation('category_electronics'),
                          ),
                          SizedBox(height: 20.h(context)),
                          CategoryCard(
                            imagePath: 'assets/images/homeimages/images 3.png',
                            label: translation('category_jobs'),
                            labelRight: 35,
                            labelBottom: 6,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Productgridcard(
                            imagePath:
                                'assets/images/homeimages/car-running-on-road-city-600nw-2647951177 1.png',
                            label: translation('category_cars'),
                            adsCount: '182',
                          ),
                          SizedBox(height: 20.h(context)),
                          Productgridcard(
                            imagePath:
                                'assets/images/homeimages/image prodact 2.png',
                            label: translation('category_real_estate'),
                            adsCount: '153',
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 25.h(context)),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.centerRight,
                    child: Text(
                      translation('best_deals_near_you'),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14.sp(context),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  SizedBox(height: 21.h(context)),
                  Row(
                    children: [
                      ProductCard(
                        imagePath: 'assets/images/homeimages/download 3.png',
                        price: '   150',
                        title: '    ${translation('product_nike_black_shoes')} ',
                      ),
                      SizedBox(width: 27.w(context)),
                      ProductCard(
                        imagePath:
                            'assets/images/homeimages/Screenshot_20260402_061011_Google 6.png',
                        price: '   700',
                        title: '    ${translation('product_playstation_5')}',
                      ),
                      SizedBox(width: 27.w(context)),

                      ProductCard(
                        imagePath:
                            'assets/images/homeimages/Screenshot_20260402_061011_Google 3.png',
                        price: '   1000',
                        title: '    ${translation('product_canon_camera')}',
                      ),
                    ],
                  ),
                  SizedBox(height: 25.h(context)),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    alignment: Alignment.centerRight,
                    child: Text(
                      translation('newly_arrived'),
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14.sp(context),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  SizedBox(height: 21.h(context)),
                  Row(
                    children: [
                      ProductCard(
                        imagePath:
                            'assets/images/homeimages/m126234-0051_Slide3_landscape-1024x1024 3.png',
                        price: '   15000',
                        title: '    ${translation('product_rolex_watch')}',
                      ),
                      SizedBox(width: 27.w(context)),
                      ProductCard(
                        imagePath: 'assets/images/homeimages/download 11.png',
                        price: '   12000',
                        title: '    G class brabus',
                      ),
                      SizedBox(width: 27.w(context)),

                      ProductCard(
                        imagePath:
                            'assets/images/homeimages/2020-cadillac-escalade-001-1567021710 1.png',
                        price: '   15000',
                        title: '    escoade 2020 ',
                      ),
                    ],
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
