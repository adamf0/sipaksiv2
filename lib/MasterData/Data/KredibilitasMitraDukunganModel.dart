import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class KredibilitasMitraDukunganModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  KredibilitasMitraDukunganModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory KredibilitasMitraDukunganModel.fromJson(Map<String, dynamic> json) {
    return KredibilitasMitraDukunganModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory KredibilitasMitraDukunganModel.empty() {
    return KredibilitasMitraDukunganModel(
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
