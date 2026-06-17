import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class DokumenPendukungModel implements JsonCastable {
  final String uuid;
  final String url_mitra;
  final String kategori;

  DokumenPendukungModel({
    required this.uuid,
    required this.url_mitra,
    required this.kategori,
  });

  factory DokumenPendukungModel.fromJson(Map<String, dynamic> json) {
    return DokumenPendukungModel(
      uuid: json['uuid'],
      url_mitra: json['url_mitra'],
      kategori: json['kategori'],
    );
  }
  factory DokumenPendukungModel.empty() {
    return DokumenPendukungModel(
      uuid: '',
      url_mitra: '',
      kategori: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'url_mitra': url_mitra,
      'kategori': kategori,
    };
  }
}
