import 'package:Ads_app/data/models/apis/ad_card_model.dart';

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
    page = json['page'] as int?;
    pageSize = json['page_size'] as int?;
    totalCount = json['total_count'] as int?;
  }
}
