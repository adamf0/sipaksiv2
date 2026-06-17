import 'package:sipaksi/ShareKernel/Data/DefaultOptionWithRef.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class TemaPenelitianModel extends DefaultOptionWithRef implements JsonCastable {
  TemaPenelitianModel({
    required String uuid,
    required String label,
    final String? ref,
  }) : super(uuid: uuid, label: label, ref: ref);

  factory TemaPenelitianModel.fromJson(Map<String, dynamic> json) {
    return TemaPenelitianModel(
      uuid: json['uuid'],
      label: json['label'],
      ref: json['ref'],
    );
  }
  factory TemaPenelitianModel.empty() {
    return TemaPenelitianModel(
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
