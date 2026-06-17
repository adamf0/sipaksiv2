import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class DokumenKontrakModel implements JsonCastable {
  final String uuid;
  final String url_berkas;

  DokumenKontrakModel({
    required this.uuid,
    required this.url_berkas,
  });

  factory DokumenKontrakModel.fromJson(Map<String, dynamic> json) {
    return DokumenKontrakModel(
      uuid: json['uuid'],
      url_berkas: json['url_berkas'],
    );
  }
  factory DokumenKontrakModel.empty() {
    return DokumenKontrakModel(
      uuid: '',
      url_berkas: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'url_berkas': url_berkas,
    };
  }
}
