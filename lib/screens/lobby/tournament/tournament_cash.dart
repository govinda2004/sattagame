import 'package:flutter/material.dart';

import '../../../models.dart/tournaments.dart/tournaments_all.dart';
import 'custom_tournament.dart';

class TournamentCash extends StatelessWidget {
  const TournamentCash({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: ListView.builder(
        itemCount: 0,
        itemBuilder: (context, index) {
          return CustomTournamentWidget(
            data: Tournaments(),
          );
        },
      ),
    );
  }
}
