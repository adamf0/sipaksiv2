import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class DosenModel implements JsonCastable {
  final String uuid;
  final String nidn;
  final String nama;
  final String? fakultas;
  final String? prodi;
  final String jenisKelamin;

  DosenModel({
    required this.uuid,
    required this.nidn,
    required this.nama,
    this.fakultas,
    this.prodi,
    required this.jenisKelamin,
  });

  factory DosenModel.fromJson(Map<String, dynamic> json) {
    return DosenModel(
      uuid: json['uuid'],
      nidn: json['nidn'],
      nama: json['nama'],
      fakultas: json['fakultas'],
      prodi: json['prodi'],
      jenisKelamin: json['jenisKelamin'],
    );
  }
  factory DosenModel.empty() {
    return DosenModel(
      uuid: '',
      nidn: '',
      nama: '',
      fakultas: '',
      prodi: '',
      jenisKelamin: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'nidn': nidn,
      'nama': nama,
      'fakultas': fakultas,
      'prodi': prodi,
      'jenisKelamin': jenisKelamin,
    };
  }
}
