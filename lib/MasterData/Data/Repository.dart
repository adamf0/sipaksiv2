import 'package:sipaksi/MasterData/Data/KelompokMitraModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriLuaranModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KelompokRabModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KomponenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/SatuanModel.dart';
import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';

class Repository {
  Repository();

  List<dynamic> source(JsonCastable target) {
    if (target is KelompokRabModel) {
      return [
        KelompokRabModel(uuid: "1", label: "kelompok rab A"),
        KelompokRabModel(uuid: "2", label: "kelompok rab B"),
      ];
    }
    if (target is KategoriLuaranModel) {
      return [
        KategoriLuaranModel(uuid: "1", label: "kategori luaran A", status: ''),
        KategoriLuaranModel(uuid: "2", label: "kategori luaran B", status: ''),
      ];
    }
    if (target is KelompokMitraModel) {
      return [
        KelompokMitraModel(uuid: "1", label: "kelompok mitra A"),
        KelompokMitraModel(uuid: "2", label: "kelompok mitra B"),
      ];
    }
    if (target is KomponenModel) {
      return [
        KomponenModel(uuid: "1", label: "komponen A", maxPagu: 10000),
        KomponenModel(uuid: "2", label: "komponen B"),
      ];
    }
    if (target is SatuanModel) {
      return [
        SatuanModel(uuid: "1", label: "satuan A"),
        SatuanModel(uuid: "2", label: "satuan B"),
      ];
    }
    return [];
  }
}
