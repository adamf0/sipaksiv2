import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KategoriSkemaModel implements JsonCastable {
  final String uuid;
  final String label;
  final int min;
  final int max;

  KategoriSkemaModel({
    required this.uuid,
    required this.label,
    required this.min,
    required this.max,
  });

  factory KategoriSkemaModel.fromJson(Map<String, dynamic> json) {
    return KategoriSkemaModel(
      uuid: json['uuid'],
      label: json['label'],
      min: json['min'],
      max: json['max'],
    );
  }
  factory KategoriSkemaModel.empty() {
    return KategoriSkemaModel(
      uuid: '',
      label: '',
      min: 0,
      max: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'min': min,
      'max': max,
    };
  }
}
