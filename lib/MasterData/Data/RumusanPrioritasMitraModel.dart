import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RumusanPrioritasMitraModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  RumusanPrioritasMitraModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory RumusanPrioritasMitraModel.fromJson(Map<String, dynamic> json) {
    return RumusanPrioritasMitraModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory RumusanPrioritasMitraModel.empty() {
    return RumusanPrioritasMitraModel(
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
