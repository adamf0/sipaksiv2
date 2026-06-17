import 'package:flutter/material.dart';
import 'package:sipaksi/Report/Data/PlayerDataModel.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart';

//deprecated
class PlayerDataList extends StatelessWidget {
  final List<PlayerDataModel> players;
  final String? nama;
  final String? fakultas;
  final String? prodi;

  const PlayerDataList({
    super.key,
    required this.players,
    this.nama,
    this.fakultas,
    this.prodi,
  });

  bool _containsFilter(PlayerDataModel player) {
    final lowerName = player.name.toLowerCase();
    if (nama != null && lowerName.contains(nama!.toLowerCase())) return true;
    if (fakultas != null && lowerName.contains(fakultas!.toLowerCase()))
      return true;
    if (prodi != null && lowerName.contains(prodi!.toLowerCase())) return true;
    return false;
  }

  Widget _buildRow({
    required String number,
    required String name,
    required String totalData,
    required String totalMoney,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      color: bgColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        leading: Text(
          number,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w300,
            fontSize: 14,
          ),
          textAlign: TextAlign.right,
          overflow: TextOverflow.ellipsis,
        ),
        title: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                name,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 1,
              child: Text(
                totalData,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                totalMoney,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
                textAlign: TextAlign.right,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dummyPodiumPlayers = List.generate(100, (index) {
      return PlayerDataModel(
        name: 'unknown',
        totalData: 0,
        totalMoney: 0,
        numberWinner: index + 1, // 1-based podium position
      );
    });

    if (players.isEmpty) {
      // Dummy row when player list is empty
      return Column(
        children: dummyPodiumPlayers.map((player) {
          return _buildRow(
            number: player.numberWinner.toString(),
            name: "-",
            totalData: "-",
            totalMoney: "-",
            bgColor: Colors.blue.shade400,
            textColor: Colors.white,
          );
        }).toList(),
      );
    }

    return Column(
      children: players.map((player) {
        final isMatch = _containsFilter(player);

        return _buildRow(
          number: player.numberWinner.toString(),
          name: player.name,
          totalData: player.totalData.toString(),
          totalMoney: formatAmount(player.totalMoney),
          bgColor: isMatch ? Colors.white : Colors.blue.shade400,
          textColor: isMatch ? Colors.blue.shade400 : Colors.white,
        );
      }).toList(),
    );
  }
}
