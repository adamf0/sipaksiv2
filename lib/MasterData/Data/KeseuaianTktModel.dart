import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KeseuaianTktModel implements JsonCastable {
  final String uuid;
  final String label;

  KeseuaianTktModel({
    required this.uuid,
    required this.label,
  });

  factory KeseuaianTktModel.fromJson(Map<String, dynamic> json) {
    return KeseuaianTktModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory KeseuaianTktModel.empty() {
    return KeseuaianTktModel(
      uuid: '',
      label: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
    };
  }
}
