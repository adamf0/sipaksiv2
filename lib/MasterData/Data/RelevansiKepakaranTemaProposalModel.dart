import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RelevansiKepakaranTemaProposalModel implements JsonCastable {
  final String uuid;
  final String label;
  final int skor;

  RelevansiKepakaranTemaProposalModel({
    required this.uuid,
    required this.label,
    required this.skor,
  });

  factory RelevansiKepakaranTemaProposalModel.fromJson(
      Map<String, dynamic> json) {
    return RelevansiKepakaranTemaProposalModel(
      uuid: json['uuid'],
      label: json['label'],
      skor: json['skor'],
    );
  }
  factory RelevansiKepakaranTemaProposalModel.empty() {
    return RelevansiKepakaranTemaProposalModel(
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
