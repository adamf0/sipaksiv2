import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class InovasiPemesahanMasalahModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  InovasiPemesahanMasalahModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory InovasiPemesahanMasalahModel.fromJson(Map<String, dynamic> json) {
    return InovasiPemesahanMasalahModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory InovasiPemesahanMasalahModel.empty() {
    return InovasiPemesahanMasalahModel(
      uuid: '',
      label: '',
      skor: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'skor': skor,
    };
  }
}
