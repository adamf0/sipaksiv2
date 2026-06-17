import 'package:sipaksi/PenelitianHibah/Data/BidangFokusModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/DokumenKontrakModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/DokumenPendukungModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/DosenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriSkemaModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriTktModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/LuaranModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/MahasiswaModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/NonDosenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/IPenelitianHibah.dart';
import 'package:sipaksi/PenelitianHibah/Data/PrioritasModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RabModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu1Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu2Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu3Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/TemaPenelitianModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/TopikPenelitianModel.dart';
import 'package:sipaksi/ShareKernel/Data/ImageBackground.dart';
import 'package:sipaksi/ShareKernel/Data/Images.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';

class PenelitianHibahModel implements IPenelitianHibah {
  final String uuid;
  final DosenModel? pengaju;
  final String judul;
  final String tanggal;

  final List<DokumenKontrakModel> kontrak;
  final List<DokumenPendukungModel> pendukung;
  final List<RabModel> rab;
  final List<LuaranModel> luaran;
  final String? proposalLink;
  final List<NonDosenModel> lainnya;
  final List<MahasiswaModel> mahasiswa;
  final List<DosenModel> dosen;

  final RumpunIlmu1Model? rumpunIlmu1;
  final RumpunIlmu2Model? rumpunIlmu2;
  final RumpunIlmu3Model? rumpunIlmu3;

  final BidangFokusModel? bidangFokus;
  final TemaPenelitianModel? tema;
  final TopikPenelitianModel? topik;
  final PrioritasModel? prioritasRiset;

  final KategoriSkemaModel kelompokSkema;
  final int tkt;
  final KategoriTktModel kategoriTkt;

  final Images assets;
  final PenelitianStatus status;
  final bool isMember;

  PenelitianHibahModel({
    required this.assets,
    required this.uuid,
    this.pengaju,
    required this.judul,
    required this.tanggal,
    this.kontrak = const [],
    this.pendukung = const [],
    this.rab = const [],
    this.luaran = const [],
    this.proposalLink,
    this.lainnya = const [],
    this.mahasiswa = const [],
    this.dosen = const [],
    required this.rumpunIlmu1,
    this.rumpunIlmu2,
    this.rumpunIlmu3,
    this.bidangFokus,
    this.tema,
    this.topik,
    this.prioritasRiset,
    required this.kelompokSkema,
    required this.tkt,
    required this.kategoriTkt,
    required this.status,
    this.isMember = false,
  });

  factory PenelitianHibahModel.fromJson(Map<String, dynamic> json) {
    return PenelitianHibahModel(
        assets: Images(
          source: ImageBackground().getRandomImageAsset(),
          type: "local",
        ),
        uuid: json['uuid'],
        pengaju: json['pengaju'] != null
            ? DosenModel.fromJson(json['pengaju'])
            : null,
        judul: json['judul'],
        tanggal: json['tanggal'],
        kontrak: (json['kontrak'] as List<dynamic>?)
                ?.map((e) => DokumenKontrakModel.fromJson(e))
                .toList() ??
            [],
        pendukung: (json['pendukung'] as List<dynamic>?)
                ?.map((e) => DokumenPendukungModel.fromJson(e))
                .toList() ??
            [],
        rab: (json['rab'] as List<dynamic>?)?.map((e) => RabModel.fromJson(e)).toList() ??
            [],
        luaran: (json['luaran'] as List<dynamic>?)
                ?.map((e) => LuaranModel.fromJson(e))
                .toList() ??
            [],
        proposalLink: json['proposalLink'],
        lainnya: (json['lainnya'] as List<dynamic>?)
                ?.map((e) => NonDosenModel.fromJson(e))
                .toList() ??
            [],
        mahasiswa: (json['mahasiswa'] as List<dynamic>?)
                ?.map((e) => MahasiswaModel.fromJson(e))
                .toList() ??
            [],
        dosen: (json['dosen'] as List<dynamic>?)?.map((e) => DosenModel.fromJson(e)).toList() ?? [],
        rumpunIlmu1: json['rumpunIlmu1'] != null ? RumpunIlmu1Model.fromJson(json['rumpunIlmu1']) : null,
        rumpunIlmu2: json['rumpunIlmu2'] != null ? RumpunIlmu2Model.fromJson(json['rumpunIlmu2']) : null,
        rumpunIlmu3: json['rumpunIlmu3'] != null ? RumpunIlmu3Model.fromJson(json['rumpunIlmu3']) : null,
        bidangFokus: json['bidangFokus'] != null ? BidangFokusModel.fromJson(json['bidangFokus']) : null,
        tema: json['tema'] != null ? TemaPenelitianModel.fromJson(json['tema']) : null,
        topik: json['topik'] != null ? TopikPenelitianModel.fromJson(json['topik']) : null,
        prioritasRiset: json['prioritasRiset'] != null ? PrioritasModel.fromJson(json['prioritasRiset']) : null,
        kelompokSkema: KategoriSkemaModel.fromJson(json['kelompokSkema']),
        tkt: json['tkt'],
        kategoriTkt: KategoriTktModel.fromJson(json['kategoriTkt']),
        status: PenelitianStatusExtension.fromString(json['status']));
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'judul': judul,
      'tanggal': tanggal,
      'kontrak': kontrak.map((e) => e.toJson()).toList(),
      'pendukung': pendukung.map((e) => e.toJson()).toList(),
      'rab': rab.map((e) => e.toJson()).toList(),
      'luaran': luaran.map((e) => e.toJson()).toList(),
      'proposalLink': proposalLink,
      'lainnya': lainnya.map((e) => e.toJson()).toList(),
      'mahasiswa': mahasiswa.map((e) => e.toJson()).toList(),
      'dosen': dosen.map((e) => e.toJson()).toList(),
      'rumpunIlmu1': rumpunIlmu1?.toJson(),
      'rumpunIlmu2': rumpunIlmu2?.toJson(),
      'rumpunIlmu3': rumpunIlmu3?.toJson(),
      'bidangFokus': bidangFokus?.toJson(),
      'tema': tema?.toJson(),
      'topik': topik?.toJson(),
      'prioritasRiset': prioritasRiset?.toJson(),
      'kelompokSkema': kelompokSkema.toJson(),
      'tkt': tkt,
      'kategoriTkt': kategoriTkt.toJson(),
    };
  }
}
