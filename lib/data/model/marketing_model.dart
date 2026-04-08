// lib/data/model/advertisement_model.dart
class MarketingModel {
  int? marketingId;
  String marketingTitleAr;
  String marketingTitleEn;
  String marketingSubtitleAr;
  String marketingSubtitleEn;
  String marketingImage;

  MarketingModel({
    this.marketingId,
    required this.marketingTitleAr,
    required this.marketingTitleEn,
    required this.marketingSubtitleAr,
    required this.marketingSubtitleEn,
    required this.marketingImage,
  });

  factory MarketingModel.fromJson(Map<String, dynamic> json) {
    return MarketingModel(
      marketingId: int.tryParse(json['advertisements_id'].toString()),
      marketingTitleAr: json['advertisements_title_ar'] ?? '',
      marketingTitleEn: json['advertisements_title_en'] ?? '',
      marketingSubtitleAr: json['advertisements_subtitle_ar'] ?? '',
      marketingSubtitleEn: json['advertisements_subtitle_en'] ?? '',
      marketingImage: json['advertisements_image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'advertisements_id': marketingId,
      'advertisements_title_ar': marketingTitleAr,
      'advertisements_title_en': marketingTitleEn,
      'advertisements_subtitle_ar': marketingSubtitleAr,
      'advertisements_subtitle_en': marketingSubtitleEn,
      'advertisements_image': marketingImage,
    };
  }
}