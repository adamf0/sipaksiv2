import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class SotaKebaharuanModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  SotaKebaharuanModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory SotaKebaharuanModel.fromJson(Map<String, dynamic> json) {
    return SotaKebaharuanModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory SotaKebaharuanModel.empty() {
    return SotaKebaharuanModel(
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
