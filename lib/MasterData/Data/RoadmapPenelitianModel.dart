import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RoadmapPenelitianModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  RoadmapPenelitianModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory RoadmapPenelitianModel.fromJson(Map<String, dynamic> json) {
    return RoadmapPenelitianModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory RoadmapPenelitianModel.empty() {
    return RoadmapPenelitianModel(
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
