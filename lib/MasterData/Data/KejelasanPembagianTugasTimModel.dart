import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KejelasanPembagianTugasTimModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KejelasanPembagianTugasTimModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KejelasanPembagianTugasTimModel.fromJson(Map<String, dynamic> json) {
    return KejelasanPembagianTugasTimModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KejelasanPembagianTugasTimModel.empty() {
    return KejelasanPembagianTugasTimModel(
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
