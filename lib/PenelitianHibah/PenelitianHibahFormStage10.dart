import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/PenelitianHibah/Data/KelompokRabModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KomponenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RabModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/SatuanModel.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/NotFound.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Formatter/CurrencyInputFormatter.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart' as mf;

class PenelitianHibahFormStage10 extends StatefulWidget {
  const PenelitianHibahFormStage10({super.key});

  @override
  State<PenelitianHibahFormStage10> createState() =>
      _PenelitianHibahFormStage10State();
}

class _PenelitianHibahFormStage10State
    extends State<PenelitianHibahFormStage10> {
  List<RabModel> listRab = [];
  Set<String> deletingIds = {};

  Map<String, List<RabModel>> get groupedRab {
    Map<String, List<RabModel>> map = {};
    for (var rab in listRab) {
      map.putIfAbsent(rab.kelompok_rab, () => []).add(rab);
    }
    return map;
  }

  int get grandTotal {
    return listRab.fold(0, (sum, rab) => sum + rab.total);
  }

  void _onDeleteRab(RabModel rab) async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              children: [
                const Center(
                  child: Text(
                    "Yakin ingin menghapus item rab dari daftar?",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Tidak Perlu"),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        setState(() {
                          deletingIds.add(rab.uuid);
                        });

                        await Future.delayed(const Duration(seconds: 1));

                        setState(() {
                          listRab.removeWhere((d) => d.uuid == rab.uuid);
                          deletingIds.remove(rab.uuid);
                        });
                      },
                      child: const Text(
                        "Ya, Keluarkan",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAdd(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 1,
          maxChildSize: 1,
          minChildSize: 1,
          builder: (context, scrollController) {
            return _BottomSheetAddRab(
              scrollController: scrollController,
              onAdd: (rab) {
                Navigator.pop(context);
                setState(() {
                  listRab.add(rab);
                });
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue.shade300,
        centerTitle: true,
        title: Text(
          "Rab",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            child: listRab.isEmpty
                ? const NotFound()
                : ListView(
                    children: groupedRab.entries.map((entry) {
                      final groupName = entry.key;
                      final groupItems = entry.value;
                      final groupTotal =
                          groupItems.fold(0, (sum, rab) => sum + rab.total);

                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                groupName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...groupItems.map((rab) {
                                final isDeleting =
                                    deletingIds.contains(rab.uuid);

                                double hargaSatuan = 0;
                                if (rab.harga_satuan == null) {
                                  hargaSatuan =
                                      (rab.total / (rab.item ?? 1)).toDouble();
                                } else {
                                  hargaSatuan = rab.total.toDouble();
                                }
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  subtitle: Wrap(
                                    runSpacing: 4,
                                    children: [
                                      InfoRow(
                                        icon: Icons.tag,
                                        text: rab.komponen ??
                                            'tidak ada komponen',
                                      ),
                                      InfoRow(
                                        icon: Icons.calculate,
                                        text:
                                            '${rab.item ?? 1} x ${mf.formatRupiah(hargaSatuan)}',
                                      ),
                                      InfoRow(
                                        icon: Icons.category,
                                        text: rab.satuan ??
                                            'satuan tidak diketahui',
                                      ),
                                    ],
                                  ),
                                  trailing: isDeleting
                                      ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2),
                                        )
                                      : IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () => _onDeleteRab(rab),
                                        ),
                                );
                              }).toList(),
                              const Divider(),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'Subtotal: ${mf.formatRupiah(groupTotal.toDouble())}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Total Keseluruhan',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    Text(
                      '${mf.formatRupiah(grandTotal.toDouble())}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          _showAdd(context);
        },
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Modal BottomSheet Input Form
class _BottomSheetAddRab extends StatefulWidget {
  final ScrollController scrollController;
  final Function(RabModel) onAdd;

  const _BottomSheetAddRab({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddRab> createState() => _BottomSheetAddRabState();
}

class _BottomSheetAddRabState extends State<_BottomSheetAddRab> {
  SlideStatus statusTambah = SlideStatus.idle;
  bool totalReadOnly = false;

  final TextEditingController itemController = TextEditingController();
  final TextEditingController hargaSatuanController = TextEditingController();
  final TextEditingController totalController = TextEditingController();

  List<KelompokRabModel> kelompokRabOptions = [
    KelompokRabModel(uuid: 'wajib', label: 'Wajib'),
    KelompokRabModel(uuid: 'tambahan', label: 'Tambahan'),
  ];
  KelompokRabModel? kelompokRab;

  List<KomponenModel> komponenOptions = [
    KomponenModel(uuid: '1', label: 'kategori1'),
    KomponenModel(uuid: '2', label: 'kategori2'),
  ];
  KomponenModel? komponen;

  List<SatuanModel> satuanOptions = [
    SatuanModel(uuid: '1a', label: 'hello'),
    SatuanModel(uuid: '2a', label: 'world'),
  ];
  SatuanModel? satuan;

  int? _toInt(String s) => int.tryParse(s.trim());

  bool get isFormValid {
    final hasKelompok = kelompokRab != null;
    final hasTotal = mf.parseCurrency(totalController.text) != null;
    final hasItem = int.tryParse(itemController.text.trim()) != null;
    final hasHarga = mf.parseCurrency(hargaSatuanController.text) != null;

    return hasKelompok && (hasTotal || (hasItem && hasHarga));
  }

  void _submit() {
    if (isFormValid) {
      setState(() {
        statusTambah = SlideStatus.loading;
      });

      // Simulasi API call 2 detik
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        setState(() {
          statusTambah = SlideStatus.success;
        });

        // Tutup sheet setelah sukses, kasih delay dikit biar animasi check sempat tampil
        Future.delayed(const Duration(seconds: 1), () {
          if (!mounted) return;

          // Reset state setelah sheet tertutup
          setState(() {
            statusTambah = SlideStatus.idle;
          });

          // ignore: use_build_context_synchronously
          final rab = RabModel(
            uuid: DateTime.now().millisecondsSinceEpoch.toString(),
            id_kelompk_rab: kelompokRab?.uuid ?? '',
            kelompok_rab: kelompokRab?.label ?? '',
            id_komponen: komponen?.uuid,
            komponen: komponen?.label,
            item: int.parse(
                itemController.text.isEmpty ? '1' : itemController.text),
            id_satuan: satuan?.uuid,
            satuan: satuan?.label,
            harga_satuan: mf.parseCurrency(hargaSatuanController.text),
            total: mf.parseCurrency(totalController.text) ?? 0,
          );

          // Add to the list
          widget.onAdd(rab);

          // Reset the form fields
          itemController.clear();
          hargaSatuanController.clear();
          totalController.clear();
          setState(() {
            kelompokRab = null;
            komponen = null;
            satuan = null;
          });
        });
      });
    }
  }

  @override
  void initState() {
    super.initState();
    itemController.addListener(_updateTotalIfNeeded);
    hargaSatuanController.addListener(_updateTotalIfNeeded);
    totalController.addListener(() => setState(() {})); // optional
  }

  // int? mf.parseCurrency(String text) {
  //   final clean = text.replaceAll(RegExp(r'[^0-9]'), '');
  //   if (clean.isEmpty) return null;
  //   return int.tryParse(clean);
  // }

  void _updateTotalIfNeeded() {
    final item = int.tryParse(itemController.text);
    final harga = mf.parseCurrency(hargaSatuanController.text);

    if (item != null && harga != null) {
      final total = item * harga;

      // final formatter = NumberFormat.currency(
      //   locale: 'id_ID',
      //   symbol: 'Rp ',
      //   decimalDigits: 0,
      // );

      setState(() {
        totalController.text = mf.formatRupiah(total.toDouble());
        totalController.selection = TextSelection.fromPosition(
          TextPosition(offset: totalController.text.length),
        );
        totalReadOnly = true;
      });
    } else {
      setState(() {
        totalReadOnly = false;
      });
    }
  }

  @override
  void dispose() {
    itemController.dispose();
    hargaSatuanController.dispose();
    totalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Material(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: SingleChildScrollView(
            controller: widget.scrollController,
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  HeadBottomSheet(onClose: () {
                    Navigator.pop(context);
                  }),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Kelompok Rab",
                    requirement: true,
                    requirementSize: 12,
                  ),
                  kelompokRabOptions.isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada kelompok rab yang tersedia')
                      : CustomRadio<KelompokRabModel>(
                          options: kelompokRabOptions,
                          selected: kelompokRab,
                          onSelected: (value) {
                            setState(() {
                              kelompokRab = value;
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
                        ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Komponen",
                    requirementSize: 12,
                  ),
                  komponenOptions.isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada komponen yang tersedia')
                      : CustomRadio<KomponenModel>(
                          options: komponenOptions,
                          selected: komponen,
                          onSelected: (value) {
                            setState(() {
                              komponen = value;
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
                        ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Item",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: itemController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "",
                      hintStyle:
                          const TextStyle(fontSize: 14, color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Satuan",
                    requirementSize: 12,
                  ),
                  satuanOptions.isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada satuan yang tersedia')
                      : CustomRadio<SatuanModel>(
                          options: satuanOptions,
                          selected: satuan,
                          onSelected: (value) {
                            setState(() {
                              satuan = value;
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
                        ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Harga Satuan",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: hargaSatuanController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [CurrencyInputFormatter()],
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "",
                      hintStyle:
                          const TextStyle(fontSize: 14, color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Total",
                    requirement: true,
                  ),
                  TextFormField(
                    controller: totalController,
                    readOnly: totalReadOnly,
                    keyboardType: TextInputType.number,
                    inputFormatters: [CurrencyInputFormatter()],
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "",
                      hintStyle:
                          const TextStyle(fontSize: 14, color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.grey, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SlideToUnlock(
                    status: statusTambah,
                    enabled: isFormValid,
                    onUnlockRequested: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
