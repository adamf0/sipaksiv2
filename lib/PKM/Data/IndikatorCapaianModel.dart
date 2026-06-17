import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class IndikatorCapaianModel implements JsonCastable {
  final String uuid;
  final String label;
  final String? status;

  IndikatorCapaianModel({
    required this.uuid,
    required this.label,
    this.status,
  });

  factory IndikatorCapaianModel.fromJson(Map<String, dynamic> json) {
    return IndikatorCapaianModel(
      uuid: json['uuid'],
      label: json['label'],
      status: json['status'],
    );
  }
  factory IndikatorCapaianModel.empty() {
    return IndikatorCapaianModel(
      uuid: '',
      label: '',
      status: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'status': status,
    };
  }
}
