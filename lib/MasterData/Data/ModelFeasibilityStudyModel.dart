import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class ModelFeasibilityStudyModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  ModelFeasibilityStudyModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory ModelFeasibilityStudyModel.fromJson(Map<String, dynamic> json) {
    return ModelFeasibilityStudyModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory ModelFeasibilityStudyModel.empty() {
    return ModelFeasibilityStudyModel(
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
