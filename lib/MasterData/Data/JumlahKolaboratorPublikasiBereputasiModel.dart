import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class JumlahKolaboratorPublikasiBereputasiModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  JumlahKolaboratorPublikasiBereputasiModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory JumlahKolaboratorPublikasiBereputasiModel.fromJson(
      Map<String, dynamic> json) {
    return JumlahKolaboratorPublikasiBereputasiModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory JumlahKolaboratorPublikasiBereputasiModel.empty() {
    return JumlahKolaboratorPublikasiBereputasiModel(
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
