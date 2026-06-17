import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RelevansiKualitasReferensiModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  RelevansiKualitasReferensiModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory RelevansiKualitasReferensiModel.fromJson(Map<String, dynamic> json) {
    return RelevansiKualitasReferensiModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory RelevansiKualitasReferensiModel.empty() {
    return RelevansiKualitasReferensiModel(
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
