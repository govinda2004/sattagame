class AppBanners {
  List<Banners>? banners;

  AppBanners({this.banners});

  AppBanners.fromJson(Map<String, dynamic> json) {
    if (json['banners'] != null) {
      banners = <Banners>[];
      json['banners'].forEach((v) {
        banners!.add(Banners.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (banners != null) {
      data['banners'] = banners!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Banners {
  String? sId;
  String? bannerName;
  List<String>? bannerImage;
  String? bannerPosition;
  bool? isActive;
  int? iV;

  Banners({
    this.sId,
    this.bannerName,
    this.bannerImage,
    this.bannerPosition,
    this.isActive,
    this.iV,
  });

  Banners.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    bannerName = json['banner_name'];
    bannerImage = json['banner_image'].cast<String>();
    bannerPosition = json['banner_position'];
    isActive = json['is_active'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['banner_name'] = bannerName;
    data['banner_image'] = bannerImage;
    data['banner_position'] = bannerPosition;
    data['is_active'] = isActive;
    data['__v'] = iV;
    return data;
  }
}
