import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class NonDosenModel implements JsonCastable {
  final String uuid;
  final String? nomorIdentitas;
  final String nama;
  final String? afiliasi;

  NonDosenModel({
    required this.uuid,
    this.nomorIdentitas,
    required this.nama,
    this.afiliasi,
  });

  factory NonDosenModel.fromJson(Map<String, dynamic> json) {
    return NonDosenModel(
      uuid: json['uuid'],
      nomorIdentitas: json['nomorIdentitas'],
      nama: json['nama'],
      afiliasi: json['afiliasi'],
    );
  }
  factory NonDosenModel.empty() {
    return NonDosenModel(
      uuid: '',
      nomorIdentitas: '',
      nama: '',
      afiliasi: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'nomorIdentitas': nomorIdentitas,
      'nama': nama,
      'afiliasi': afiliasi,
    };
  }
}
