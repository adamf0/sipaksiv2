import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KetajamanPerumusanMasalahModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KetajamanPerumusanMasalahModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KetajamanPerumusanMasalahModel.fromJson(Map<String, dynamic> json) {
    return KetajamanPerumusanMasalahModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KetajamanPerumusanMasalahModel.empty() {
    return KetajamanPerumusanMasalahModel(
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
