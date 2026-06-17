import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class VideoKegiatanModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  VideoKegiatanModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory VideoKegiatanModel.fromJson(Map<String, dynamic> json) {
    return VideoKegiatanModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory VideoKegiatanModel.empty() {
    return VideoKegiatanModel(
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
