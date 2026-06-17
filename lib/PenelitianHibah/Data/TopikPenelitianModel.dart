import 'package:sipaksi/ShareKernel/Data/DefaultOptionWithRef.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class TopikPenelitianModel extends DefaultOptionWithRef
    implements JsonCastable {
  TopikPenelitianModel({
    required String uuid,
    required String label,
    final String? ref,
  }) : super(uuid: uuid, label: label, ref: ref);

  factory TopikPenelitianModel.fromJson(Map<String, dynamic> json) {
    return TopikPenelitianModel(
      uuid: json['uuid'],
      label: json['label'],
      ref: json['ref'],
    );
  }
  factory TopikPenelitianModel.empty() {
    return TopikPenelitianModel(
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
