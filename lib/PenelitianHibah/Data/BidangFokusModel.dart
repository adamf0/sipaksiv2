import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class BidangFokusModel extends DefaultOption implements JsonCastable {
  BidangFokusModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory BidangFokusModel.fromJson(Map<String, dynamic> json) {
    return BidangFokusModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory BidangFokusModel.empty() {
    return BidangFokusModel(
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
