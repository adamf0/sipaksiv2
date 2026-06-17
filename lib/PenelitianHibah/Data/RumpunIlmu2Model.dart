import 'package:sipaksi/ShareKernel/Data/DefaultOptionWithRef.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RumpunIlmu2Model extends DefaultOptionWithRef implements JsonCastable {
  RumpunIlmu2Model({
    required String uuid,
    required String label,
    final String? ref,
  }) : super(uuid: uuid, label: label, ref: ref);

  factory RumpunIlmu2Model.fromJson(Map<String, dynamic> json) {
    return RumpunIlmu2Model(
      uuid: json['uuid'],
      label: json['label'],
      ref: json['ref'],
    );
  }
  factory RumpunIlmu2Model.empty() {
    return RumpunIlmu2Model(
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
