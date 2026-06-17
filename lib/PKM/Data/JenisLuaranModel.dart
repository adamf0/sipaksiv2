import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class JenisLuaranModel extends DefaultOption implements JsonCastable {
  JenisLuaranModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory JenisLuaranModel.fromJson(Map<String, dynamic> json) {
    return JenisLuaranModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory JenisLuaranModel.empty() {
    return JenisLuaranModel(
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
