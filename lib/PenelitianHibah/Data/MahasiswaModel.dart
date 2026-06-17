import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class MahasiswaModel implements JsonCastable {
  final String uuid;
  final String nim;
  final String nama;
  final String? fakultas;
  final String? prodi;
  final String jenisKelamin;

  MahasiswaModel({
    required this.uuid,
    required this.nim,
    required this.nama,
    this.fakultas,
    this.prodi,
    required this.jenisKelamin,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      uuid: json['uuid'],
      nim: json['nim'],
      nama: json['nama'],
      fakultas: json['fakultas'],
      prodi: json['prodi'],
      jenisKelamin: json['jenisKelamin'],
    );
  }
  factory MahasiswaModel.empty() {
    return MahasiswaModel(
      uuid: '',
      nim: '',
      nama: '',
      fakultas: '',
      prodi: '',
      jenisKelamin: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'nim': nim,
      'nama': nama,
      'fakultas': fakultas,
      'prodi': prodi,
      'jenisKelamin': jenisKelamin,
    };
  }
}
