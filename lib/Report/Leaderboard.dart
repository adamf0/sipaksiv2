import 'package:flutter/material.dart';
import 'package:sipaksi/Report/Component/LeaderboardTabs.dart';
import 'package:sipaksi/Report/Component/PodiumSection.dart';
import 'package:sipaksi/Report/Data/Data.dart';
import 'package:sipaksi/Report/Data/PlayerDataModel.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart';
import 'package:table_sticky_headers/table_sticky_headers.dart';

class Leaderboard extends StatefulWidget {
  const Leaderboard({super.key});

  @override
  _LeaderboardState createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  int _selectedTabIndex = 0;

  Widget _buildPodium() {
    if (_selectedTabIndex == 0) {
      return PodiumSection(topPlayers: getSortedPlayersIndividual());
    } else if (_selectedTabIndex == 1) {
      return PodiumSection(topPlayers: getGroupedByFakultas());
    } else {
      return PodiumSection(topPlayers: getGroupedByProdi());
    }
  }

  /// Menyiapkan data dalam format List<List<String>> untuk StickyHeadersTable
  List<List<String>> _generateTableData(
      List<PlayerDataModel> playersList, bool isEmpty) {
    return playersList.map((player) {
      return [
        isEmpty ? "-" : player.name,
        isEmpty ? "-" : "${player.totalData.toString()} Data",
        isEmpty ? "-" : formatAmount(player.totalMoney),
      ];
    }).toList();
  }

  /// Judul kolom horizontal
  List<String> _buildTitleColumns() => ['Nama', 'Total Pengajuan', 'Nominal'];

  /// Judul baris vertikal (urutan nomor)
  List<String> _buildTitleRows(List<PlayerDataModel> playersList) =>
      playersList.map((p) => p.numberWinner.toString()).toList();

  Widget _buildStickyTable(List<PlayerDataModel> playersList, bool isEmpty) {
    final data = _generateTableData(playersList, isEmpty);
    final titleColumns = _buildTitleColumns();
    final titleRows = _buildTitleRows(playersList);

    return StickyHeadersTable(
      columnsLength: titleColumns.length,
      rowsLength: titleRows.length,
      showHorizontalScrollbar: false,
      showVerticalScrollbar: false,
      columnsTitleBuilder: (i) => Text(
        titleColumns[i],
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      rowsTitleBuilder: (i) => Text(
        titleRows[i],
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      contentCellBuilder: (i, j) => Text(
        data[j][i],
        style: TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: 14,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        softWrap: true,
      ),
      legendCell: const Text(
        'No',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      cellDimensions: CellDimensions.fixed(
        contentCellWidth: 120,
        contentCellHeight: 48,
        stickyLegendWidth: 50,
        stickyLegendHeight: 48,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool checkEmpty = false;
    List<PlayerDataModel> dataList;
    if (_selectedTabIndex == 0) {
      dataList = getSortedPlayersIndividual();
    } else if (_selectedTabIndex == 1) {
      dataList = getGroupedByFakultas();
    } else {
      dataList = getGroupedByProdi();
    }

    if (dataList.isEmpty) {
      checkEmpty = true;
      dataList = List.generate(100, (index) {
        return PlayerDataModel(
          name: 'unknown',
          totalData: 0,
          totalMoney: 0,
          numberWinner: index + 1,
        );
      });
    }

    final List<PlayerDataModel> playersToShow =
        dataList.length > 3 ? dataList.sublist(3) : [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Leader Board Insentif',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: Colors.blue.shade400,
        child: Column(
          children: [
            Container(
              color: Colors.blue.shade300,
              child: Column(
                children: [
                  LeaderboardTabs(
                    selectedTabIndex: _selectedTabIndex,
                    onTabChange: (index) {
                      setState(() {
                        _selectedTabIndex = index;
                      });
                    },
                  ),
                  _buildPodium(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8.0),
                color: Colors.white,
                child: _buildStickyTable(playersToShow, checkEmpty),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:sipaksi/Report/Component/LeaderboardTabs.dart';
// import 'package:sipaksi/Report/Component/PlayerDataList.dart';
// import 'package:sipaksi/Report/Component/PodiumSection.dart';
// import 'package:sipaksi/Report/Data/Data.dart';
// import 'package:sipaksi/Report/Data/PlayerDataModel.dart';

// class Leaderboard extends StatefulWidget {
//   const Leaderboard({super.key});

//   @override
//   _LeaderboardState createState() => _LeaderboardState();
// }

// class _LeaderboardState extends State<Leaderboard> {
//   int _selectedTabIndex = 0;

//   Widget _buildList() {
//     if (_selectedTabIndex == 0) {
//       List<PlayerDataModel> individuals =
//           getSortedPlayersIndividual().length > 3
//               ? getSortedPlayersIndividual().sublist(3)
//               : [];
//       return PlayerDataList(
//         players: individuals,
//         nama: "jason",
//       );
//     } else if (_selectedTabIndex == 1) {
//       List<PlayerDataModel> fakultasList = getGroupedByFakultas().length > 3
//           ? getGroupedByFakultas().sublist(3)
//           : [];
//       return PlayerDataList(
//         players: fakultasList,
//         fakultas: "fakultas c",
//       );
//     } else {
//       // tabIndex == 2
//       List<PlayerDataModel> prodiList =
//           getGroupedByProdi().length > 3 ? getGroupedByProdi().sublist(3) : [];
//       return PlayerDataList(
//         players: prodiList,
//         prodi: "prodi 3",
//       );
//     }
//   }

//   Widget _buildPodium() {
//     if (_selectedTabIndex == 0) {
//       return PodiumSection(topPlayers: getSortedPlayersIndividual());
//     } else if (_selectedTabIndex == 1) {
//       return PodiumSection(topPlayers: getGroupedByFakultas());
//     } else {
//       return PodiumSection(topPlayers: getGroupedByProdi());
//     }
//   }

//   Widget _buildHeader() {
//     return Container(
//       color: Colors.blue.shade500,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//       child: Row(
//         children: const [
//           Expanded(
//             flex: 1,
//             child: Text(
//               'No',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.left,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             flex: 3,
//             child: Text(
//               'Nama',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Text(
//               'Data',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               'Nominal',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.right,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue.shade300,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: const Text(
//           'Leader Board Insentif',
//           style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body: Container(
//         color: Colors.blue.shade400,
//         child: Column(
//           children: [
//             Container(
//               color: Colors.blue.shade300,
//               child: Column(
//                 children: [
//                   LeaderboardTabs(
//                     selectedTabIndex: _selectedTabIndex,
//                     onTabChange: (index) {
//                       setState(() {
//                         _selectedTabIndex = index;
//                       });
//                     },
//                   ),
//                   _buildPodium(),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: CustomScrollView(
//                 slivers: [
//                   SliverPersistentHeader(
//                     pinned: true,
//                     delegate: _SliverAppBarDelegate(
//                       minHeight: 40,
//                       maxHeight: 40,
//                       child: _buildHeader(),
//                     ),
//                   ),
//                   SliverList(
//                     delegate: SliverChildListDelegate([_buildList()]),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
//   final double minHeight;
//   final double maxHeight;
//   final Widget child;

//   _SliverAppBarDelegate({
//     required this.minHeight,
//     required this.maxHeight,
//     required this.child,
//   });

//   @override
//   double get minExtent => minHeight;

//   @override
//   double get maxExtent => maxHeight > minHeight ? maxHeight : minHeight;

//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return child;
//   }

//   @override
//   bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
//     return maxHeight != oldDelegate.maxHeight ||
//         minHeight != oldDelegate.minHeight ||
//         child != oldDelegate.child;
//   }
// }
