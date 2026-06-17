import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RelevansiProdukKepentinganNasionalModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  RelevansiProdukKepentinganNasionalModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory RelevansiProdukKepentinganNasionalModel.fromJson(
      Map<String, dynamic> json) {
    return RelevansiProdukKepentinganNasionalModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory RelevansiProdukKepentinganNasionalModel.empty() {
    return RelevansiProdukKepentinganNasionalModel(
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
