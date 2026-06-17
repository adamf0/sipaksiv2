import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KesesuaianWaktuRabLuaranFasilitasModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KesesuaianWaktuRabLuaranFasilitasModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KesesuaianWaktuRabLuaranFasilitasModel.fromJson(
      Map<String, dynamic> json) {
    return KesesuaianWaktuRabLuaranFasilitasModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KesesuaianWaktuRabLuaranFasilitasModel.empty() {
    return KesesuaianWaktuRabLuaranFasilitasModel(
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
