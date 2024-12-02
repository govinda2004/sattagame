class CreateGame {
  bool? success;
  String? message;
  Games? games;

  CreateGame({this.success, this.message, this.games});

  CreateGame.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    games = json['Games'] != null ? Games.fromJson(json['Games']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (games != null) {
      data['Games'] = games!.toJson();
    }
    return data;
  }
}

class Games {
  String? gameType;
  String? gameSubType;
  int? seats;
  String? pointValue;
  int? entryFee;
  int? prize;
  int? deals;
  String? status;
  String? botAllowed;
  Jokers? jokers;
  Jokers? middleDropScore;
  Jokers? cardsDeckSearch;
  Jokers? dealingCardsScore;
  Jokers? dealCardsFetchCount;
  Jokers? scoreDrop;
  String? date;
  String? createdAt;
  String? sId;
  int? iV;

  Games(
      {this.gameType,
      this.gameSubType,
      this.seats,
      this.pointValue,
      this.entryFee,
      this.prize,
      this.deals,
      this.status,
      this.botAllowed,
      this.jokers,
      this.middleDropScore,
      this.cardsDeckSearch,
      this.dealingCardsScore,
      this.dealCardsFetchCount,
      this.scoreDrop,
      this.date,
      this.createdAt,
      this.sId,
      this.iV});

  Games.fromJson(Map<String, dynamic> json) {
    gameType = json['gameType'];
    gameSubType = json['gameSubType'];
    seats = json['seats'];
    pointValue = json['pointValue'];
    entryFee = json['entryFee'];
    prize = json['prize'];
    deals = json['deals'];
    status = json['status'];
    botAllowed = json['botAllowed'];
    jokers = json['jokers'] != null ? Jokers.fromJson(json['jokers']) : null;
    middleDropScore = json['middleDropScore'] != null
        ? Jokers.fromJson(json['middleDropScore'])
        : null;
    cardsDeckSearch = json['cardsDeckSearch'] != null
        ? Jokers.fromJson(json['cardsDeckSearch'])
        : null;
    dealingCardsScore = json['dealingCardsScore'] != null
        ? Jokers.fromJson(json['dealingCardsScore'])
        : null;
    dealCardsFetchCount = json['dealCardsFetchCount'] != null
        ? Jokers.fromJson(json['dealCardsFetchCount'])
        : null;
    scoreDrop =
        json['scoreDrop'] != null ? Jokers.fromJson(json['scoreDrop']) : null;
    date = json['date'];
    createdAt = json['createdAt'];
    sId = json['_id'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gameType'] = gameType;
    data['gameSubType'] = gameSubType;
    data['seats'] = seats;
    data['pointValue'] = pointValue;
    data['entryFee'] = entryFee;
    data['prize'] = prize;
    data['deals'] = deals;
    data['status'] = status;
    data['botAllowed'] = botAllowed;
    if (jokers != null) {
      data['jokers'] = jokers!.toJson();
    }
    if (middleDropScore != null) {
      data['middleDropScore'] = middleDropScore!.toJson();
    }
    if (cardsDeckSearch != null) {
      data['cardsDeckSearch'] = cardsDeckSearch!.toJson();
    }
    if (dealingCardsScore != null) {
      data['dealingCardsScore'] = dealingCardsScore!.toJson();
    }
    if (dealCardsFetchCount != null) {
      data['dealCardsFetchCount'] = dealCardsFetchCount!.toJson();
    }
    if (scoreDrop != null) {
      data['scoreDrop'] = scoreDrop!.toJson();
    }
    data['date'] = date;
    data['createdAt'] = createdAt;
    data['_id'] = sId;
    data['__v'] = iV;
    return data;
  }
}

class Jokers {
  int? min;
  int? max;

  Jokers({this.min, this.max});

  Jokers.fromJson(Map<String, dynamic> json) {
    min = json['min'];
    max = json['max'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['min'] = min;
    data['max'] = max;
    return data;
  }
}
