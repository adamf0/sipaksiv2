import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KategoriLuaranModel implements JsonCastable {
  final String uuid;
  final String label;
  final String status;
  final String? ref;

  KategoriLuaranModel({
    required this.uuid,
    required this.label,
    required this.status,
    this.ref,
  });

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'status': status,
      'ref': ref,
    };
  }

  factory KategoriLuaranModel.fromJson(Map<String, dynamic> json) {
    return KategoriLuaranModel(
      uuid: json['uuid'],
      label: json['label'],
      status: json['status'],
      ref: json['ref'],
    );
  }
  factory KategoriLuaranModel.empty() {
    return KategoriLuaranModel(
      uuid: '',
      label: '',
      status: '',
      ref: '',
    );
  }
}
