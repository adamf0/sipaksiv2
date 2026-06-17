import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class PotensiKetercapaianLuaranDijanjikanModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  PotensiKetercapaianLuaranDijanjikanModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory PotensiKetercapaianLuaranDijanjikanModel.fromJson(
      Map<String, dynamic> json) {
    return PotensiKetercapaianLuaranDijanjikanModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory PotensiKetercapaianLuaranDijanjikanModel.empty() {
    return PotensiKetercapaianLuaranDijanjikanModel(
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
