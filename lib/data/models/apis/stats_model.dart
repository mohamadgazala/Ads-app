class StatsModel {
  int? carsCount;
  int? realEstateCount;

  StatsModel({this.carsCount, this.realEstateCount});

  StatsModel.fromJson(Map<String, dynamic> json) {
    carsCount = json['cars_count'] as int?;
    realEstateCount = json['real_estate_count'] as int?;
  }

  Map<String, dynamic> toJson() => {
    'cars_count': carsCount,
    'real_estate_count': realEstateCount,
  };
}
