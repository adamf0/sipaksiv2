import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class PublikasiDisitasiProposalModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  PublikasiDisitasiProposalModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory PublikasiDisitasiProposalModel.fromJson(Map<String, dynamic> json) {
    return PublikasiDisitasiProposalModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory PublikasiDisitasiProposalModel.empty() {
    return PublikasiDisitasiProposalModel(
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
