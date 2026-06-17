import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class IndexPublikasiModel extends DefaultOption implements JsonCastable {
  IndexPublikasiModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  factory IndexPublikasiModel.fromJson(Map<String, dynamic> json) {
    return IndexPublikasiModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory IndexPublikasiModel.empty() {
    return IndexPublikasiModel(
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
