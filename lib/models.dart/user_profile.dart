class UserProfile {
  Player? player;

  UserProfile({this.player});

  UserProfile.fromJson(Map<String, dynamic> json) {
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (player != null) {
      data['player'] = player!.toJson();
    }
    return data;
  }
}

class Player {
  PanCard? panCard;
  PanCard? aadharCard;
  PanCard? addressProof;
  String? sId;
  String? cuid;
  String? userName;
  String? email;
  String? phone;
  String? password;
  int? referralCode;
  String? registeredAt;
  bool? isActive;
  bool? isBlocked;
  String? emailToken;
  String? emailTokenExpires;
  String? resetPasswordToken;
  String? resetPasswordExpires;
  String? accessToken;
  String? deviceToken;
  String? otp;
  int? iV;
  String? addressLineOne;
  String? addressLineTwo;
  String? birthday;
  String? city;
  String? firstName;
  String? gender;
  String? lastName;
  String? lastUpdatedAt;
  String? pincode;
  String? state;

  Player({
    this.panCard,
    this.aadharCard,
    this.addressProof,
    this.sId,
    this.cuid,
    this.userName,
    this.email,
    this.phone,
    this.password,
    this.referralCode,
    this.registeredAt,
    this.isActive,
    this.isBlocked,
    this.emailToken,
    this.emailTokenExpires,
    this.resetPasswordToken,
    this.resetPasswordExpires,
    this.accessToken,
    this.deviceToken,
    this.otp,
    this.iV,
    this.addressLineOne,
    this.addressLineTwo,
    this.birthday,
    this.city,
    this.firstName,
    this.gender,
    this.lastName,
    this.lastUpdatedAt,
    this.pincode,
    this.state,
  });

  Player.fromJson(Map<String, dynamic> json) {
    panCard =
        json['panCard'] != null ? PanCard.fromJson(json['panCard']) : null;
    aadharCard = json['aadharCard'] != null
        ? PanCard.fromJson(json['aadharCard'])
        : null;
    addressProof = json['addressProof'] != null
        ? PanCard.fromJson(json['addressProof'])
        : null;
    sId = json['_id'];
    cuid = json['cuid'];
    userName = json['userName'];
    email = json['email'];
    phone = json['phone'];
    password = json['password'];
    referralCode = json['referralCode'];
    registeredAt = json['registeredAt'];
    isActive = json['isActive'];
    isBlocked = json['isBlocked'];
    emailToken = json['emailToken'];
    emailTokenExpires = json['emailTokenExpires'];
    resetPasswordToken = json['resetPasswordToken'];
    resetPasswordExpires = json['resetPasswordExpires'];
    accessToken = json['accessToken'];
    deviceToken = json['deviceToken'];
    otp = json['otp'];
    iV = json['__v'];
    addressLineOne = json['addressLineOne'];
    addressLineTwo = json['addressLineTwo'];
    birthday = json['birthday'];
    city = json['city'];
    firstName = json['firstName'];
    gender = json['gender'];
    lastName = json['lastName'];
    lastUpdatedAt = json['lastUpdatedAt'];
    pincode = json['pincode'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (panCard != null) {
      data['panCard'] = panCard!.toJson();
    }
    if (aadharCard != null) {
      data['aadharCard'] = aadharCard!.toJson();
    }
    if (addressProof != null) {
      data['addressProof'] = addressProof!.toJson();
    }
    data['_id'] = sId;
    data['cuid'] = cuid;
    data['userName'] = userName;
    data['email'] = email;
    data['phone'] = phone;
    data['password'] = password;
    data['referralCode'] = referralCode;
    data['registeredAt'] = registeredAt;
    data['isActive'] = isActive;
    data['isBlocked'] = isBlocked;
    data['emailToken'] = emailToken;
    data['emailTokenExpires'] = emailTokenExpires;
    data['resetPasswordToken'] = resetPasswordToken;
    data['resetPasswordExpires'] = resetPasswordExpires;
    data['accessToken'] = accessToken;
    data['deviceToken'] = deviceToken;
    data['otp'] = otp;
    data['__v'] = iV;
    data['addressLineOne'] = addressLineOne;
    data['addressLineTwo'] = addressLineTwo;
    data['birthday'] = birthday;
    data['city'] = city;
    data['firstName'] = firstName;
    data['gender'] = gender;
    data['lastName'] = lastName;
    data['lastUpdatedAt'] = lastUpdatedAt;
    data['pincode'] = pincode;
    data['state'] = state;
    return data;
  }
}

class PanCard {
  String? status;

  PanCard({this.status});

  PanCard.fromJson(Map<String, dynamic> json) {
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    return data;
  }
}
