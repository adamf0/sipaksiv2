import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriSkemaModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriTktModel.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage2 extends StatefulWidget {
  const PenelitianHibahFormStage2({super.key});

  @override
  State<PenelitianHibahFormStage2> createState() =>
      _PenelitianHibahFormStage2State();
}

class _PenelitianHibahFormStage2State extends State<PenelitianHibahFormStage2> {
  SlideStatus statusUpdate = SlideStatus.idle;

  List<KategoriSkemaModel> kategoriSkemaOptions = [
    KategoriSkemaModel(uuid: '1', label: 'PDP', min: 1, max: 2),
    KategoriSkemaModel(uuid: '2', label: 'Dasar', min: 1, max: 3),
    KategoriSkemaModel(uuid: '3', label: 'Terapan', min: 4, max: 6),
    KategoriSkemaModel(uuid: '4', label: 'Kolaborasi', min: 6, max: 9),
    KategoriSkemaModel(uuid: '5', label: 'Lainnya', min: 0, max: 3),
  ];
  KategoriSkemaModel? kategoriSkema;

  List<int> tktOptions = [];
  int? tkt;

  List<KategoriTktModel> kategoriTktOptions = [
    KategoriTktModel(uuid: '1', label: 'hello'),
    KategoriTktModel(uuid: '2', label: 'world'),
    KategoriTktModel(uuid: '3', label: 'hello'),
    KategoriTktModel(uuid: '4', label: 'world'),
    KategoriTktModel(uuid: '5', label: 'hello'),
    KategoriTktModel(uuid: '6', label: 'world'),
    KategoriTktModel(uuid: '7', label: 'hello'),
    KategoriTktModel(uuid: '8', label: 'world'),
  ];
  KategoriTktModel? kategoriTkt;

  @override
  void initState() {
    super.initState();
  }

  void generateTktOptions(KategoriSkemaModel kategoriSkema) {
    tktOptions.clear();
    tktOptions.addAll(List.generate(
      kategoriSkema.max - kategoriSkema.min + 1,
      (index) => kategoriSkema.min + index,
    ).where((value) => value > 0));
  }

  bool isValid() {
    return kategoriSkema != null && tkt != null && kategoriTkt != null;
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
            "Skema Penelitian",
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
                  title: "Kelompok Skema",
                  requirement: true,
                ),
                kategoriSkemaOptions.isEmpty
                    ? EmptyCustomRadio(
                        label: 'tidak ada kategori skema yang tersedia')
                    : CustomRadio<KategoriSkemaModel>(
                        options: kategoriSkemaOptions,
                        selected: kategoriSkema,
                        onSelected: (value) {
                          setState(() {
                            kategoriSkema = value;
                            generateTktOptions(value);
                          });
                        },
                        getLabel: (item) => item.label,
                        getUuid: (item) => item.uuid,
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "TKT",
                  requirement: true,
                ),
                tktOptions.isEmpty
                    ? EmptyCustomRadio(
                        label: kategoriSkema == null
                            ? 'pilih dulu kategori skemanya'
                            : 'tidak ada data tkt yang tersedia')
                    : CustomRadio<int>(
                        options: tktOptions,
                        selected: tkt,
                        onSelected: (value) {
                          setState(() {
                            tkt = value;
                          });
                        },
                        getLabel: (item) => item.toString(),
                        getUuid: (item) => item.toString(),
                      ),
                const SizedBox(height: 8),
                const Label(
                  title: "Kategori TKT",
                  requirement: true,
                ),
                Column(
                  children: kategoriTktOptions.map((item) {
                    final isSelected = kategoriTkt?.uuid == item.uuid;
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue.shade400 : Colors.white,
                        border: isSelected
                            ? Border.all(
                                color: Colors.blue.shade400,
                                width: 2,
                              )
                            : Border.all(color: Colors.grey.shade500),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        title: Text(
                          item.label,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                        trailing: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                              )
                            : null,
                        onTap: () {
                          setState(() {
                            kategoriTkt = item;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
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
