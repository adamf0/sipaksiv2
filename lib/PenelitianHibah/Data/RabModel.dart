import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class RabModel implements JsonCastable {
  final String uuid;
  final String id_kelompk_rab;
  final String kelompok_rab;

  final String? id_komponen;
  final String? komponen;

  final int? item;

  final String? id_satuan;
  final String? satuan;

  final int? harga_satuan;
  final int total;

  RabModel({
    required this.uuid,
    required this.id_kelompk_rab,
    required this.kelompok_rab,
    this.id_komponen,
    this.komponen,
    this.item,
    this.id_satuan,
    this.satuan,
    required this.harga_satuan,
    required this.total,
  });

  factory RabModel.fromJson(Map<String, dynamic> json) {
    return RabModel(
      uuid: json['uuid'],
      id_kelompk_rab: json['id_kelompk_rab'],
      kelompok_rab: json['kelompok_rab'],
      id_komponen: json['id_komponen'],
      komponen: json['komponen'],
      item: json['item'],
      id_satuan: json['id_satuan'],
      satuan: json['satuan'],
      harga_satuan: json['harga_satuan'],
      total: json['total'],
    );
  }

  factory RabModel.empty() {
    return RabModel(
      uuid: '',
      id_kelompk_rab: '',
      kelompok_rab: '',
      id_komponen: '',
      komponen: '',
      item: null,
      id_satuan: '',
      satuan: '',
      harga_satuan: null,
      total: 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'id_kelompk_rab': id_kelompk_rab,
      'kelompok_rab': kelompok_rab,
      'id_komponen': id_komponen,
      'komponen': komponen,
      'item': item,
      'id_satuan': id_satuan,
      'satuan': satuan,
      'harga_satuan': harga_satuan,
      'total': total,
    };
  }
}
