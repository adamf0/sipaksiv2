import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KategoriModel extends DefaultOption implements JsonCastable {
  KategoriModel({
    required String uuid,
    required String label,
  }) : super(uuid: uuid, label: label);

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
    };
  }

  factory KategoriModel.fromJson(Map<String, dynamic> json) {
    return KategoriModel(
      uuid: json['uuid'],
      label: json['label'],
    );
  }
  factory KategoriModel.empty() {
    return KategoriModel(
      uuid: '',
      label: '',
    );
  }
}
