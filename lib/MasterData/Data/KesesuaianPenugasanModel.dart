import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KesesuaianPenugasanModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KesesuaianPenugasanModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KesesuaianPenugasanModel.fromJson(Map<String, dynamic> json) {
    return KesesuaianPenugasanModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KesesuaianPenugasanModel.empty() {
    return KesesuaianPenugasanModel(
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
