import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class AkurasiPenelitianModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  AkurasiPenelitianModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory AkurasiPenelitianModel.fromJson(Map<String, dynamic> json) {
    return AkurasiPenelitianModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory AkurasiPenelitianModel.empty() {
    return AkurasiPenelitianModel(
      uuid: '',
      label: '',
      skor: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'label': label,
      'skor': skor,
    };
  }
}
