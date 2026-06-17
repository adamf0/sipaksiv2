import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class MetodeRencanaKegiatanModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  MetodeRencanaKegiatanModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory MetodeRencanaKegiatanModel.fromJson(Map<String, dynamic> json) {
    return MetodeRencanaKegiatanModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory MetodeRencanaKegiatanModel.empty() {
    return MetodeRencanaKegiatanModel(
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
