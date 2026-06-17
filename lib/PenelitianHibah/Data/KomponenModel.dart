import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KomponenModel implements JsonCastable {
  final String uuid;
  final String label;
  final double? maxPagu;

  KomponenModel({
    required this.uuid,
    required this.label,
    this.maxPagu,
  });

  factory KomponenModel.fromJson(Map<String, dynamic> json) {
    return KomponenModel(
      uuid: json['uuid'],
      label: json['label'],
      maxPagu: json['maxPagu'],
    );
  }
  factory KomponenModel.empty() {
    return KomponenModel(
      uuid: '',
      label: '',
      maxPagu: null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'maxPagu': maxPagu,
    };
  }
}
