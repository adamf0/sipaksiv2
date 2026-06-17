import 'package:sipaksi/ShareKernel/Data/DefaultOptionWithRef.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RumpunIlmu3Model extends DefaultOptionWithRef implements JsonCastable {
  RumpunIlmu3Model({
    required String uuid,
    required String label,
    final String? ref,
  }) : super(uuid: uuid, label: label, ref: ref);

  factory RumpunIlmu3Model.fromJson(Map<String, dynamic> json) {
    return RumpunIlmu3Model(
      uuid: json['uuid'],
      label: json['label'],
      ref: json['ref'],
    );
  }
  factory RumpunIlmu3Model.empty() {
    return RumpunIlmu3Model(
      uuid: '',
      label: '',
      ref: null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'ref': ref,
    };
  }
}
