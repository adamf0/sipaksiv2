import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class LuaranModel implements JsonCastable {
  final String uuid;
  final String id_kategori;
  final String kategori;

  final String? id_kategori_luaran;
  final String? kategori_luaran;

  final String? keterangan;
  final String? link;
  final String jenis;

  LuaranModel(
      {required this.uuid,
      required this.id_kategori,
      required this.kategori,
      this.id_kategori_luaran,
      this.kategori_luaran,
      this.keterangan,
      this.link,
      required this.jenis});

  factory LuaranModel.fromJson(Map<String, dynamic> json) {
    return LuaranModel(
      uuid: json['uuid'],
      id_kategori: json['id_kategori'],
      kategori: json['kategori'],
      id_kategori_luaran: json['id_kategori_luaran'],
      kategori_luaran: json['kategori_luaran'],
      keterangan: json['keterangan'],
      link: json['link'],
      jenis: json['jenis'],
    );
  }

  factory LuaranModel.empty() {
    return LuaranModel(
      uuid: '',
      id_kategori: '',
      kategori: '',
      id_kategori_luaran: '',
      kategori_luaran: '',
      keterangan: '',
      link: '',
      jenis: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'id_kategori': id_kategori,
      'kategori': kategori,
      'id_kategori_luaran': id_kategori_luaran,
      'kategori_luaran': kategori_luaran,
      'keterangan': keterangan,
      'link': link,
      'jenis': jenis,
    };
  }
}
