import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KebaharuanReferensiModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KebaharuanReferensiModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KebaharuanReferensiModel.fromJson(Map<String, dynamic> json) {
    return KebaharuanReferensiModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KebaharuanReferensiModel.empty() {
    return KebaharuanReferensiModel(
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
