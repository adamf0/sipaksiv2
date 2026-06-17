import 'package:sipaksi/Report/Data/PublicationTypeModel.dart';

class PlayerDataModel {
  final String name;
  final List<PublicationTypeModel>?
      publications; // nullable, karena grup mungkin gak ada
  final String? fakultas; // nullable, karena grup mungkin gak ada
  final String? prodi; // nullable juga
  final Map<String, int>? publicationValues;
  int numberWinner;
  double totalMoney;
  int totalData;

  PlayerDataModel({
    required this.name,
    this.publications,
    this.fakultas,
    this.prodi,
    this.publicationValues,
    this.numberWinner = 0,
    this.totalMoney = 0,
    this.totalData = 0,
  }) {
    // Jika publications dan publicationValues tersedia, hitung totalMoney dan totalData
    if (publications != null && publicationValues != null) {
      totalMoney = 0;
      totalData = 0;
      for (var publication in publications!) {
        var value = publicationValues![publication.name] ?? 0;
        totalMoney += value * publication.count;
        totalData += publication.count;
      }
    }
  }
}
