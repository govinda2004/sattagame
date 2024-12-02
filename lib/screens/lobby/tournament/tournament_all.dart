import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:rummy/repository/tournament.dart';

import '../../../models.dart/tournaments.dart/tournaments_all.dart';
import 'custom_tournament.dart';

class TournamentAll extends StatelessWidget {
  const TournamentAll({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // log(allTournaments["tournament"].runtimeType.toString());
    // log(allTournaments.keys.toString());
    // log(allTournaments.values.toString());
    // log(allTournaments["tournament"].length.toString());
    var tournaments = TournamentsAll.fromJson(allTournaments);

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: ListView.builder(
        itemCount: tournaments.tournaments?.length ?? 0,
        itemBuilder: (context, index) {
          return CustomTournamentWidget(
            data: tournaments.tournaments![index],
          );
        },
      ),
    );
  }
}
