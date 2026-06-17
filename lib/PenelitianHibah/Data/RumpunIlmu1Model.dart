import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RumpunIlmu1Model extends DefaultOption implements JsonCastable {
  RumpunIlmu1Model({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory RumpunIlmu1Model.fromJson(Map<String, dynamic> json) {
    return RumpunIlmu1Model(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory RumpunIlmu1Model.empty() {
    return RumpunIlmu1Model(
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
