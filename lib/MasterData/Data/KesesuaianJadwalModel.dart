import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KesesuaianJadwalModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KesesuaianJadwalModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KesesuaianJadwalModel.fromJson(Map<String, dynamic> json) {
    return KesesuaianJadwalModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KesesuaianJadwalModel.empty() {
    return KesesuaianJadwalModel(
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
