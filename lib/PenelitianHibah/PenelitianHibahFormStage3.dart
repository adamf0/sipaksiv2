import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/PenelitianHibah/Data/BidangFokusModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/PrioritasModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/TemaPenelitianModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/TopikPenelitianModel.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage3 extends StatefulWidget {
  const PenelitianHibahFormStage3({super.key});

  @override
  State<PenelitianHibahFormStage3> createState() =>
      _PenelitianHibahFormStage3State();
}

class _PenelitianHibahFormStage3State extends State<PenelitianHibahFormStage3> {
  SlideStatus statusUpdate = SlideStatus.idle;

  List<BidangFokusModel> bidangFokusOptions = [
    BidangFokusModel(uuid: '1', label: 'hello'),
    BidangFokusModel(uuid: '2', label: 'world'),
  ];
  BidangFokusModel? bidangFokus;

  List<TemaPenelitianModel> temaOptions = [
    TemaPenelitianModel(uuid: '1a', label: 'hello', ref: '1'),
    TemaPenelitianModel(uuid: '2a', label: 'world', ref: '2'),
  ];
  TemaPenelitianModel? tema;

  List<TopikPenelitianModel> topikOptions = [
    TopikPenelitianModel(uuid: '11b', label: 'hello', ref: '1a'),
    TopikPenelitianModel(uuid: '21b', label: 'world', ref: '2a'),
  ];
  TopikPenelitianModel? topik;

  List<PrioritasModel> prioritasOptions = [
    PrioritasModel(uuid: '1', label: 'hello'),
    PrioritasModel(uuid: '2', label: 'world'),
  ];
  PrioritasModel? prioritas;

  @override
  void initState() {
    super.initState();
  }

  List<TemaPenelitianModel> loadTemaOptions(String uuidBidangFokus) {
    return temaOptions.where((tema) => tema.ref == uuidBidangFokus).toList();
  }

  List<TopikPenelitianModel> loadTopikOptions(String uuidTema) {
    return topikOptions.where((topik) => topik.ref == uuidTema).toList();
  }

  bool isValid() {
    return true;
  }

  void _submit() {
    setState(() {
      statusUpdate = SlideStatus.loading;
    });

    // Simulasi API call 2 detik
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        statusUpdate = SlideStatus.success;
      });

      // Tutup sheet setelah sukses, kasih delay dikit biar animasi check sempat tampil
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;

        // Reset state setelah sheet tertutup
        setState(() {
          statusUpdate = SlideStatus.idle;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: Colors.blue.shade300,
          centerTitle: true,
          title: Text(
            "Fokus Penelitian",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Label(
                  title: "Bidang Fokus Penelitian",
                  requirementSize: 12,
                ),
                bidangFokusOptions.isEmpty
                    ? const EmptyCustomRadio(
                        label:
                            'tidak ada bidang fokus penelitian yang tersedia')
                    : CustomRadio<BidangFokusModel>(
                        options: bidangFokusOptions,
                        selected: bidangFokus,
                        onSelected: (value) {
                          setState(() {
                            bidangFokus = value;
                            loadTemaOptions(value.uuid);
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Tema",
                  requirementSize: 12,
                ),
                loadTemaOptions(bidangFokus?.uuid ?? '').isEmpty
                    ? EmptyCustomRadio(
                        label: bidangFokus == null
                            ? 'pilih dulu bidang fokus penelitian'
                            : 'tidak ada tema yang tersedia')
                    : CustomRadio<TemaPenelitianModel>(
                        options: loadTemaOptions(bidangFokus?.uuid ?? ''),
                        selected: tema,
                        onSelected: (value) {
                          setState(() {
                            tema = value;
                            loadTopikOptions(value.uuid);
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Topik",
                  requirementSize: 12,
                ),
                loadTopikOptions(tema?.uuid ?? '').isEmpty
                    ? EmptyCustomRadio(
                        label: tema == null
                            ? 'pilih dulu tema penelitian'
                            : 'tidak ada topik yang tersedia')
                    : CustomRadio<TopikPenelitianModel>(
                        options: loadTopikOptions(tema?.uuid ?? ''),
                        selected: topik,
                        onSelected: (value) {
                          setState(() {
                            topik = value;
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Prioritas Riset",
                  requirementSize: 12,
                ),
                prioritasOptions.isEmpty
                    ? const EmptyCustomRadio(
                        label: 'tidak ada prioritas riset yang tersedia')
                    : CustomRadio<PrioritasModel>(
                        options: prioritasOptions,
                        selected: prioritas,
                        onSelected: (value) {
                          setState(() {
                            prioritas = value;
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 32),
                SlideToUnlock(
                  status: statusUpdate,
                  enabled: isValid(),
                  onUnlockRequested: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
