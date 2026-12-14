import 'package:Ads_app/data/model/apis/adcardmodel.dart';

class GetAdsModel {
  List<AdCardModel>? items;
  int? page;
  int? pageSize;
  int? totalCount;

  GetAdsModel({this.items, this.page, this.pageSize, this.totalCount});

  GetAdsModel.fromJson(Map<String, dynamic> json) {
    items = (json['items'] as List<dynamic>? ?? [])
        .map((e) => AdCardModel.fromJson(e as Map<String, dynamic>))
        .toList();
    page = json['page'];
    pageSize = json['page_size'];
    totalCount = json['total_count'];
  }

}
