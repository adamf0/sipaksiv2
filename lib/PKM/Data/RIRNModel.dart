import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RIRNModel extends DefaultOption implements JsonCastable {
  RIRNModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory RIRNModel.fromJson(Map<String, dynamic> json) {
    return RIRNModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory RIRNModel.empty() {
    return RIRNModel(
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
