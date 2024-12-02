class TournamentsAll {
  List<Tournaments>? tournaments;

  TournamentsAll({this.tournaments});

  TournamentsAll.fromJson(Map<String, dynamic> json) {
    if (json['tournaments'] != null) {
      tournaments = <Tournaments>[];
      json['tournaments'].forEach((v) {
        tournaments!.add(Tournaments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (tournaments != null) {
      data['tournaments'] = tournaments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tournaments {
  RegistrationStart? registrationStart;
  RegistrationStart? registrationEnd;
  RegistrationStart? tournamentStart;
  String? sId;
  String? tableName;
  String? tournamentTitle;
  String? tournamentType;
  String? tournamentGameType;
  num? pointValue;
  String? description;
  String? gameRules;
  int? adminCommission;
  String? status;
  String? botAllowed;
  String? entryFeeType;
  int? entryFee;
  int? maxPlayers;
  int? minPlayers;
  String? createdAt;
  String? date;
  int? rebuyFee;
  List<Rounds>? rounds;
  List<PrizePositions>? prizePositions;
  String? bonusAmount;
  String? isActive;
  int? iV;
  Duration? duration;
  int? poolGameType;
  int? deals;

  Tournaments(
      {this.registrationStart,
      this.registrationEnd,
      this.tournamentStart,
      this.sId,
      this.tableName,
      this.tournamentTitle,
      this.tournamentType,
      this.tournamentGameType,
      this.pointValue,
      this.description,
      this.gameRules,
      this.adminCommission,
      this.status,
      this.botAllowed,
      this.entryFeeType,
      this.entryFee,
      this.maxPlayers,
      this.minPlayers,
      this.createdAt,
      this.date,
      this.rebuyFee,
      this.rounds,
      this.prizePositions,
      this.bonusAmount,
      this.isActive,
      this.iV,
      this.duration,
      this.poolGameType,
      this.deals});

  Tournaments.fromJson(Map<String, dynamic> json) {
    registrationStart = json['registrationStart'] != null
        ? RegistrationStart.fromJson(json['registrationStart'])
        : null;
    registrationEnd = json['registrationEnd'] != null
        ? RegistrationStart.fromJson(json['registrationEnd'])
        : null;
    tournamentStart = json['tournamentStart'] != null
        ? RegistrationStart.fromJson(json['tournamentStart'])
        : null;
    sId = json['_id'];
    tableName = json['tableName'];
    tournamentTitle = json['tournamentTitle'];
    tournamentType = json['tournamentType'];
    tournamentGameType = json['tournamentGameType'];
    pointValue = json['pointValue'];
    description = json['description'];
    gameRules = json['gameRules'];
    adminCommission = json['adminCommission'];
    status = json['status'];
    botAllowed = json['botAllowed'];
    entryFeeType = json['entryFeeType'];
    entryFee = json['entryFee'];
    maxPlayers = json['maxPlayers'];
    minPlayers = json['minPlayers'];
    createdAt = json['createdAt'];
    date = json['date'];
    rebuyFee = json['rebuyFee'];
    if (json['rounds'] != null) {
      rounds = <Rounds>[];
      json['rounds'].forEach((v) {
        rounds!.add(Rounds.fromJson(v));
      });
    }
    if (json['prizePositions'] != null) {
      prizePositions = <PrizePositions>[];
      json['prizePositions'].forEach((v) {
        prizePositions!.add(PrizePositions.fromJson(v));
      });
    }
    bonusAmount = json['bonusAmount'];
    isActive = json['is_active'];
    iV = json['__v'];
    duration =
        json['duration'] != null ? Duration.fromJson(json['duration']) : null;
    poolGameType = json['poolGameType'];
    deals = json['deals'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (registrationStart != null) {
      data['registrationStart'] = registrationStart!.toJson();
    }
    if (registrationEnd != null) {
      data['registrationEnd'] = registrationEnd!.toJson();
    }
    if (tournamentStart != null) {
      data['tournamentStart'] = tournamentStart!.toJson();
    }
    data['_id'] = sId;
    data['tableName'] = tableName;
    data['tournamentTitle'] = tournamentTitle;
    data['tournamentType'] = tournamentType;
    data['tournamentGameType'] = tournamentGameType;
    data['pointValue'] = pointValue;
    data['description'] = description;
    data['gameRules'] = gameRules;
    data['adminCommission'] = adminCommission;
    data['status'] = status;
    data['botAllowed'] = botAllowed;
    data['entryFeeType'] = entryFeeType;
    data['entryFee'] = entryFee;
    data['maxPlayers'] = maxPlayers;
    data['minPlayers'] = minPlayers;
    data['createdAt'] = createdAt;
    data['date'] = date;
    data['rebuyFee'] = rebuyFee;
    if (rounds != null) {
      data['rounds'] = rounds!.map((v) => v.toJson()).toList();
    }
    if (prizePositions != null) {
      data['prizePositions'] = prizePositions!.map((v) => v.toJson()).toList();
    }
    data['bonusAmount'] = bonusAmount;
    data['is_active'] = isActive;
    data['__v'] = iV;
    if (duration != null) {
      data['duration'] = duration!.toJson();
    }
    data['poolGameType'] = poolGameType;
    data['deals'] = deals;
    return data;
  }
}

class RegistrationStart {
  String? date;
  String? time;

  RegistrationStart({this.date, this.time});

  RegistrationStart.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['time'] = time;
    return data;
  }
}

class Rounds {
  int? round;
  String? sId;
  int? qualify;

  Rounds({this.round, this.sId, this.qualify});

  Rounds.fromJson(Map<String, dynamic> json) {
    round = json['round'];
    sId = json['_id'];
    qualify = json['qualify'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['round'] = round;
    data['_id'] = sId;
    data['qualify'] = qualify;
    return data;
  }
}

class PrizePositions {
  int? from;
  int? to;
  int? amount;
  String? sId;

  PrizePositions({this.from, this.to, this.amount, this.sId});

  PrizePositions.fromJson(Map<String, dynamic> json) {
    from = json['from'];
    to = json['to'];
    amount = json['amount'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['from'] = from;
    data['to'] = to;
    data['amount'] = amount;
    data['_id'] = sId;
    return data;
  }
}

class Duration {
  String? type;
  int? time;

  Duration({this.type, this.time});

  Duration.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['time'] = time;
    return data;
  }
}
