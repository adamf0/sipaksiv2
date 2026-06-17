import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class PrioritasModel extends DefaultOption implements JsonCastable {
  PrioritasModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory PrioritasModel.fromJson(Map<String, dynamic> json) {
    return PrioritasModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory PrioritasModel.empty() {
    return PrioritasModel(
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
