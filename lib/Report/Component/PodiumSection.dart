import 'package:flutter/material.dart';
import 'package:sipaksi/Report/Data/PlayerDataModel.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart';

class PodiumSection extends StatelessWidget {
  final List<PlayerDataModel>
      topPlayers; // bisa PlayerData atau PlayerGroupData

  const PodiumSection({super.key, required this.topPlayers});

  @override
  Widget build(BuildContext context) {
    final dummyPodiumPlayers = List.generate(3, (index) {
      return PlayerDataModel(
        name: 'unknown',
        totalData: 0,
        totalMoney: 0,
        numberWinner: index + 1, // 1-based podium position
      );
    });

    // Pastikan hanya ambil maksimal 3 data
    final podiumPlayers = topPlayers.take(3).toList();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: (podiumPlayers.isNotEmpty ? podiumPlayers : dummyPodiumPlayers)
          .map((player) {
        return PodiumUser(
          player: player,
        );
      }).toList(),
    );
  }
}

class PodiumUser extends StatelessWidget {
  final dynamic player;
  const PodiumUser({
    super.key,
    required this.player,
  });
  @override
  Widget build(BuildContext context) {
    Color colorTropy = switch (player.numberWinner) {
      1 => Color(0xFFFFD700),
      2 => Color(0xFFC0C0C0),
      _ => Color(0xFFCD7F32),
    };
    return Container(
      child: Column(
        children: [
          Icon(Icons.emoji_events, color: colorTropy, size: 30),
          const SizedBox(height: 5),
          const CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage('assets/avatar.jpg'),
          ),
          const SizedBox(height: 8),
          Text(
            player.name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w300,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            '${player.totalData.toString()} Data',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w300,
              fontSize: 14,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            formatAmount(player.totalMoney),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
