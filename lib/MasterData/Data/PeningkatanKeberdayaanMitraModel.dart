import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class PeningkatanKeberdayaanMitraModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  PeningkatanKeberdayaanMitraModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory PeningkatanKeberdayaanMitraModel.fromJson(Map<String, dynamic> json) {
    return PeningkatanKeberdayaanMitraModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory PeningkatanKeberdayaanMitraModel.empty() {
    return PeningkatanKeberdayaanMitraModel(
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
