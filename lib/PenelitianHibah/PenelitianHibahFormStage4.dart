import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu1Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu2Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu3Model.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage4 extends StatefulWidget {
  const PenelitianHibahFormStage4({super.key});

  @override
  State<PenelitianHibahFormStage4> createState() =>
      _PenelitianHibahFormStage4State();
}

class _PenelitianHibahFormStage4State extends State<PenelitianHibahFormStage4> {
  SlideStatus statusUpdate = SlideStatus.idle;

  List<RumpunIlmu1Model> rumpunIlmuOptions = [
    RumpunIlmu1Model(uuid: '1', label: 'hello'),
    RumpunIlmu1Model(uuid: '2', label: 'world'),
  ];
  RumpunIlmu1Model? rumpunIlmu;

  List<RumpunIlmu2Model> rumpumIlmu2Options = [
    RumpunIlmu2Model(uuid: '1a', label: 'hello', ref: '1'),
    RumpunIlmu2Model(uuid: '2a', label: 'world', ref: '2'),
  ];
  RumpunIlmu2Model? rumpunIlmu2;

  List<RumpunIlmu3Model> rumpunIlmu3Options = [
    RumpunIlmu3Model(uuid: '11b', label: 'hello', ref: '1a'),
    RumpunIlmu3Model(uuid: '21b', label: 'world', ref: '2a'),
  ];
  RumpunIlmu3Model? rumpunIlmu3;

  @override
  void initState() {
    super.initState();
  }

  List<RumpunIlmu2Model> loadRumpunIlmu2Options(String uuidrumpunIlmu) {
    return rumpumIlmu2Options
        .where((rumpunIlmu2) => rumpunIlmu2.ref == uuidrumpunIlmu)
        .toList();
  }

  List<RumpunIlmu3Model> loadRumpunIlmu3Options(String uuidrumpunIlmu2) {
    return rumpunIlmu3Options
        .where((rumpunIlmu3) => rumpunIlmu3.ref == uuidrumpunIlmu2)
        .toList();
  }

  bool isValid() {
    return rumpunIlmu != null;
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
            "Rumpun Ilmu Penelitian",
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
                  title: "Rumpun Ilmu 1",
                  requirement: true,
                ),
                rumpunIlmuOptions.isEmpty
                    ? const EmptyCustomRadio(
                        label: 'tidak ada rumpun ilmu 1 yang tersedia')
                    : CustomRadio<RumpunIlmu1Model>(
                        options: rumpunIlmuOptions,
                        selected: rumpunIlmu,
                        onSelected: (value) {
                          setState(() {
                            rumpunIlmu = value;
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Rumpun Ilmu 2",
                  requirementSize: 12,
                ),
                loadRumpunIlmu2Options(rumpunIlmu?.uuid ?? '').isEmpty
                    ? EmptyCustomRadio(
                        label: rumpunIlmu == null
                            ? 'pilih dulu rumpun ilmu 1'
                            : 'tidak ada rumpun ilmu 2 yang tersedia')
                    : CustomRadio<RumpunIlmu2Model>(
                        options: loadRumpunIlmu2Options(rumpunIlmu?.uuid ?? ''),
                        selected: rumpunIlmu2,
                        onSelected: (value) {
                          setState(() {
                            rumpunIlmu2 = value;
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Rumpun Ilmu 3",
                  requirementSize: 12,
                ),
                loadRumpunIlmu3Options(rumpunIlmu2?.uuid ?? '').isEmpty
                    ? EmptyCustomRadio(
                        label: rumpunIlmu2 == null
                            ? 'pilih dulu rumpun ilmu 2'
                            : 'tidak ada rumpun ilmu 3 yang tersedia')
                    : CustomRadio<RumpunIlmu3Model>(
                        options:
                            loadRumpunIlmu3Options(rumpunIlmu2?.uuid ?? ''),
                        selected: rumpunIlmu3,
                        onSelected: (value) {
                          setState(() {
                            rumpunIlmu3 = value;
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
