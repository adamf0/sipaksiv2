import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class FokusPengabdianModel extends DefaultOption implements JsonCastable {
  FokusPengabdianModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory FokusPengabdianModel.fromJson(Map<String, dynamic> json) {
    return FokusPengabdianModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory FokusPengabdianModel.empty() {
    return FokusPengabdianModel(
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
