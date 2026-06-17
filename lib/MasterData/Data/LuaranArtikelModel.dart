import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class LuaranArtikelModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  LuaranArtikelModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory LuaranArtikelModel.fromJson(Map<String, dynamic> json) {
    return LuaranArtikelModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory LuaranArtikelModel.empty() {
    return LuaranArtikelModel(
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
