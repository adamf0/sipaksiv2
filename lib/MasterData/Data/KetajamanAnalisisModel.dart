import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KetajamanAnalisisModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KetajamanAnalisisModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KetajamanAnalisisModel.fromJson(Map<String, dynamic> json) {
    return KetajamanAnalisisModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KetajamanAnalisisModel.empty() {
    return KetajamanAnalisisModel(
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
