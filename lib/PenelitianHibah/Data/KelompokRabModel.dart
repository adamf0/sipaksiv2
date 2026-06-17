import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KelompokRabModel extends DefaultOption implements JsonCastable {
  KelompokRabModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory KelompokRabModel.fromJson(Map<String, dynamic> json) {
    return KelompokRabModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory KelompokRabModel.empty() {
    return KelompokRabModel(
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
