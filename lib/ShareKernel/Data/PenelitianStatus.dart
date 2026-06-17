import 'package:flutter/material.dart';

enum PenelitianStatus {
  draf,
  tolak,
  tolakPendanaan,
  tolakAnggota,
  terima,
  terimaPendanaan,
  perbaikan,
  menungguAnggota,
  menungguReviewFakultas,
  menungguReviewLppm,
  menungguPilihReviewer,
  menungguReviewer,
}

extension PenelitianStatusExtension on PenelitianStatus {
  String get label {
    switch (this) {
      case PenelitianStatus.draf:
        return "Draf";
      case PenelitianStatus.tolak:
        return "Tolak";
      case PenelitianStatus.tolakPendanaan:
        return "Tidak di danai";
      case PenelitianStatus.tolakAnggota:
        return "Tolak Anggota";
      case PenelitianStatus.terima:
        return "Sudah Di Nilai";
      case PenelitianStatus.terimaPendanaan:
        return "Di danai";
      case PenelitianStatus.perbaikan:
        return "Perbaikan";
      case PenelitianStatus.menungguAnggota:
        return "Menunggu Verifikasi Anggota";
      case PenelitianStatus.menungguReviewFakultas:
        return "Menunggu Review Fakultas";
      case PenelitianStatus.menungguReviewLppm:
        return "Menunggu Review LPPM";
      case PenelitianStatus.menungguPilihReviewer:
        return "Menunggu Pilih Reviewer";
      case PenelitianStatus.menungguReviewer:
        return "Menunggu Reviewer";
    }
  }

  static PenelitianStatus fromString(String value) {
    return PenelitianStatus.values.firstWhere(
      (e) => e.toString().split('.').last.toLowerCase() == value.toLowerCase(),
      orElse: () => PenelitianStatus.draf,
    );
  }

  Color get colorBg {
    switch (this) {
      case PenelitianStatus.draf:
        return Colors.grey;
      case PenelitianStatus.tolak:
        return Colors.red;
      case PenelitianStatus.tolakPendanaan:
        return Colors.red;
      case PenelitianStatus.tolakAnggota:
        return Colors.red;
      case PenelitianStatus.terima:
        return Colors.green.shade400;
      case PenelitianStatus.terimaPendanaan:
        return Colors.green.shade700;
      case PenelitianStatus.perbaikan:
        return Colors.yellowAccent.shade700;
      case PenelitianStatus.menungguAnggota:
        return Colors.yellow.shade700;
      case PenelitianStatus.menungguReviewFakultas:
        return Colors.orange.shade700;
      case PenelitianStatus.menungguReviewLppm:
        return Colors.orange.shade700;
      case PenelitianStatus.menungguPilihReviewer:
        return Colors.blue.shade700;
      case PenelitianStatus.menungguReviewer:
        return Colors.blue.shade900;
      default:
        return Colors.white;
    }
  }

  Color get colorText {
    switch (this) {
      case PenelitianStatus.draf:
        return Colors.white;
      case PenelitianStatus.tolak:
        return Colors.white;
      case PenelitianStatus.tolakPendanaan:
        return Colors.white;
      case PenelitianStatus.tolakAnggota:
        return Colors.white;
      case PenelitianStatus.terima:
        return Colors.white;
      case PenelitianStatus.terimaPendanaan:
        return Colors.white;
      case PenelitianStatus.perbaikan:
        return Colors.black;
      case PenelitianStatus.menungguAnggota:
        return Colors.black;
      case PenelitianStatus.menungguReviewFakultas:
        return Colors.white;
      case PenelitianStatus.menungguReviewLppm:
        return Colors.white;
      case PenelitianStatus.menungguPilihReviewer:
        return Colors.white;
      case PenelitianStatus.menungguReviewer:
        return Colors.white;
      default:
        return Colors.white;
    }
  }
}
