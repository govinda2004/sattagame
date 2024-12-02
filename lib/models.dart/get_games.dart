class GetGamesModel {
  List<Games>? games;

  GetGamesModel({this.games});

  GetGamesModel.fromJson(Map<String, dynamic> json) {
    if (json['games'] != null) {
      games = <Games>[];
      json['games'].forEach((v) {
        games!.add(Games.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (games != null) {
      data['games'] = games!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Games {
  String? sId;
  String? gameType;
  String? gameSubType;
  String? description;
  String? gameRules;
  num? noOfDecks;
  num? seats;
  num? pointValue;
  num? entryFee;
  num? prize;
  num? deals;
  String? status;
  String? botAllowed;
  num? adminCommision;
  num? bonusUse;
  String? date;
  String? createdAt;
  num? iV;
  num? poolGameType;

  Games({
    this.sId,
    this.gameType,
    this.gameSubType,
    this.description,
    this.gameRules,
    this.noOfDecks,
    this.seats,
    this.pointValue,
    this.entryFee,
    this.prize,
    this.deals,
    this.status,
    this.botAllowed,
    this.adminCommision,
    this.bonusUse,
    this.date,
    this.createdAt,
    this.iV,
    this.poolGameType,
  });

  Games.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    gameType = json['gameType'];
    gameSubType = json['gameSubType'];
    description = json['description'];
    gameRules = json['gameRules'];
    noOfDecks = json['noOfDecks'];
    seats = json['seats'];
    pointValue = json['pointValue'];
    entryFee = json['entryFee'];
    prize = json['prize'];
    deals = json['deals'];
    status = json['status'];
    botAllowed = json['botAllowed'];
    adminCommision = json['adminCommision'];
    bonusUse = json['bonusUse'];
    date = json['date'];
    createdAt = json['createdAt'];
    iV = json['__v'];
    poolGameType = json['poolGameType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['gameType'] = gameType;
    data['gameSubType'] = gameSubType;
    data['description'] = description;
    data['gameRules'] = gameRules;
    data['noOfDecks'] = noOfDecks;
    data['seats'] = seats;
    data['pointValue'] = pointValue;
    data['entryFee'] = entryFee;
    data['prize'] = prize;
    data['deals'] = deals;
    data['status'] = status;
    data['botAllowed'] = botAllowed;
    data['adminCommision'] = adminCommision;
    data['bonusUse'] = bonusUse;
    data['date'] = date;
    data['createdAt'] = createdAt;
    data['__v'] = iV;
    data['poolGameType'] = poolGameType;
    return data;
  }
}
