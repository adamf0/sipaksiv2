import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KesesuaianIpteksModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KesesuaianIpteksModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KesesuaianIpteksModel.fromJson(Map<String, dynamic> json) {
    return KesesuaianIpteksModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KesesuaianIpteksModel.empty() {
    return KesesuaianIpteksModel(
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
