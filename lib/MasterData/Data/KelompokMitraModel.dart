import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KelompokMitraModel extends DefaultOption implements JsonCastable {
  KelompokMitraModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory KelompokMitraModel.fromJson(Map<String, dynamic> json) {
    return KelompokMitraModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory KelompokMitraModel.empty() {
    return KelompokMitraModel(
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
