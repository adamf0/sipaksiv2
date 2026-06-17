import 'package:sipaksi/Report/Data/PlayerDataModel.dart';
import 'package:sipaksi/Report/Data/PublicationTypeModel.dart';

const Map<String, int> publicationValues = {
  'q1': 10000000,
  'q2': 10000000,
  'q3': 10000000,
  'q4': 7500000,
  'internasional': 5000000,
  'sinta1': 7500000,
  'sinta2': 5000000,
  'sinta3': 4000000,
  'sinta4': 2500000,
  'sinta5': 750000,
  'jurnal': 500000,
  'prosiding': 3000000,
};

final List<PlayerDataModel> players = [
  PlayerDataModel(
    name: "Sebastian",
    publications: [
      PublicationTypeModel(name: 'q3', count: 1),
      PublicationTypeModel(name: 'q4', count: 1),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas A",
    prodi: "Prodi 1",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Jason",
    publications: [
      PublicationTypeModel(name: 'q3', count: 0),
      PublicationTypeModel(name: 'q4', count: 1),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas B",
    prodi: "Prodi 2",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Natalie",
    publications: [
      PublicationTypeModel(name: 'sinta1', count: 1),
      PublicationTypeModel(name: 'sinta3', count: 1),
      PublicationTypeModel(name: 'jurnal', count: 2),
    ],
    fakultas: "Fakultas A",
    prodi: "Prodi 3",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Serenity",
    publications: [
      PublicationTypeModel(name: 'sinta2', count: 1),
      PublicationTypeModel(name: 'prosiding', count: 1),
    ],
    fakultas: "Fakultas C",
    prodi: "Prodi 4",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Hannah",
    publications: [
      PublicationTypeModel(name: 'q4', count: 1),
      PublicationTypeModel(name: 'sinta5', count: 2),
    ],
    fakultas: "Fakultas B",
    prodi: "Prodi 5",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Eiden",
    publications: [
      PublicationTypeModel(name: 'internasional', count: 2),
      PublicationTypeModel(name: 'sinta1', count: 1),
    ],
    fakultas: "Fakultas A",
    prodi: "Prodi 1",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Lucas",
    publications: [
      PublicationTypeModel(name: 'q3', count: 1),
      PublicationTypeModel(name: 'sinta4', count: 1),
    ],
    fakultas: "Fakultas C",
    prodi: "Prodi 2",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Olivia",
    publications: [
      PublicationTypeModel(name: 'sinta5', count: 3),
      PublicationTypeModel(name: 'prosiding', count: 2),
    ],
    fakultas: "Fakultas B",
    prodi: "Prodi 6",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Jackson",
    publications: [
      PublicationTypeModel(name: 'q3', count: 2),
      PublicationTypeModel(name: 'q4', count: 2),
    ],
    fakultas: "Fakultas D",
    prodi: "Prodi 7",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Emma Aria",
    publications: [
      PublicationTypeModel(name: 'sinta2', count: 2),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas A",
    prodi: "Prodi 8",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Emma Arial",
    publications: [
      PublicationTypeModel(name: 'sinta2', count: 2),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas F",
    prodi: "Prodi 10",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Emma Arial 2",
    publications: [
      PublicationTypeModel(name: 'sinta2', count: 2),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas F",
    prodi: "Prodi 10",
    publicationValues: publicationValues,
  ),
  PlayerDataModel(
    name: "Emma Arial 3",
    publications: [
      PublicationTypeModel(name: 'sinta2', count: 2),
      PublicationTypeModel(name: 'internasional', count: 1),
    ],
    fakultas: "Fakultas F",
    prodi: "Prodi 10",
    publicationValues: publicationValues,
  ),
];

List<PlayerDataModel> getSortedPlayersIndividual() {
  List<PlayerDataModel> sorted =
      players.where((p) => p.totalMoney > 0).toList();
  sorted.sort((a, b) => b.totalMoney.compareTo(a.totalMoney));
  for (int i = 0; i < sorted.length; i++) {
    sorted[i].numberWinner = i + 1;
  }
  return sorted;
}

List<PlayerDataModel> getGroupedByFakultas() {
  Map<String, PlayerDataModel> grouped = {};

  for (var player in players) {
    String fakultas = player.fakultas ?? "Unknown";
    if (!grouped.containsKey(fakultas)) {
      grouped[fakultas] = PlayerDataModel(name: fakultas);
    }
    grouped[fakultas]!.totalMoney += player.totalMoney;
    grouped[fakultas]!.totalData += player.totalData;
  }

  List<PlayerDataModel> result = grouped.values.toList();
  result.sort((a, b) => b.totalMoney.compareTo(a.totalMoney));

  for (int i = 0; i < result.length; i++) {
    result[i].numberWinner = i + 1;
  }

  return result;
}

List<PlayerDataModel> getGroupedByProdi() {
  Map<String, PlayerDataModel> grouped = {};

  for (var player in players) {
    // Gabungkan fakultas + prodi supaya unik
    String key = "${player.prodi}\n(${player.fakultas})";
    if (!grouped.containsKey(key)) {
      grouped[key] = PlayerDataModel(name: key);
    }
    grouped[key]!.totalMoney += player.totalMoney;
    grouped[key]!.totalData += player.totalData;
  }

  List<PlayerDataModel> result = grouped.values.toList();
  result.sort((a, b) => b.totalMoney.compareTo(a.totalMoney));

  for (int i = 0; i < result.length; i++) {
    result[i].numberWinner = i + 1;
  }

  return result;
}
