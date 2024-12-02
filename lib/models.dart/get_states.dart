class GetAllStates {
  List<States>? states;

  GetAllStates({this.states});

  GetAllStates.fromJson(Map<String, dynamic> json) {
    if (json['states'] != null) {
      states = <States>[];
      json['states'].forEach((v) {
        states!.add(States.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (states != null) {
      data['states'] = states!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class States {
  String? sId;
  String? stateName;
  bool? playPermission;
  int? iV;

  States({this.sId, this.stateName, this.playPermission, this.iV});

  States.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    stateName = json['stateName'];
    playPermission = json['playPermission'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['stateName'] = stateName;
    data['playPermission'] = playPermission;
    data['__v'] = iV;
    return data;
  }
}
