import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KesesuaianSolusiMasalahMitraModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KesesuaianSolusiMasalahMitraModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KesesuaianSolusiMasalahMitraModel.fromJson(
      Map<String, dynamic> json) {
    return KesesuaianSolusiMasalahMitraModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KesesuaianSolusiMasalahMitraModel.empty() {
    return KesesuaianSolusiMasalahMitraModel(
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
