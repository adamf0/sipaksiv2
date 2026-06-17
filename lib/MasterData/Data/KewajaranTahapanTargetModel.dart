import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KewajaranTahapanTargetModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KewajaranTahapanTargetModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KewajaranTahapanTargetModel.fromJson(Map<String, dynamic> json) {
    return KewajaranTahapanTargetModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KewajaranTahapanTargetModel.empty() {
    return KewajaranTahapanTargetModel(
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
