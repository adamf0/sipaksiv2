import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class SatuanModel extends DefaultOption implements JsonCastable {
  SatuanModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory SatuanModel.fromJson(Map<String, dynamic> json) {
    return SatuanModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory SatuanModel.empty() {
    return SatuanModel(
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
