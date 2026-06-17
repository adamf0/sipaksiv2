import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class ArtikelMediaMassaModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  ArtikelMediaMassaModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory ArtikelMediaMassaModel.fromJson(Map<String, dynamic> json) {
    return ArtikelMediaMassaModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory ArtikelMediaMassaModel.empty() {
    return ArtikelMediaMassaModel(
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
