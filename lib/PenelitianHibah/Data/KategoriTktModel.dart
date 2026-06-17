import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KategoriTktModel implements JsonCastable {
  final String uuid;
  final String label;

  KategoriTktModel({
    required this.uuid,
    required this.label,
  });

  factory KategoriTktModel.fromJson(Map<String, dynamic> json) {
    return KategoriTktModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory KategoriTktModel.empty() {
    return KategoriTktModel(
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
