import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriLuaranModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/LuaranModel.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/NotFound.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';

class PenelitianHibahFormStage9 extends StatefulWidget {
  const PenelitianHibahFormStage9({super.key});

  @override
  State<PenelitianHibahFormStage9> createState() =>
      _PenelitianHibahFormStage9State();
}

class _PenelitianHibahFormStage9State extends State<PenelitianHibahFormStage9> {
  List<LuaranModel> listLuaran = [];

  Set<String> deletingIds = {};

  void _onDeleteLuaran(LuaranModel luaran) async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              children: [
                Center(
                  child: Text(
                    "Yakin ingin menghapus ${luaran.kategori} dengan luaran ${luaran.kategori_luaran ?? '-'} dari daftar?",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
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
                          deletingIds.add(luaran.uuid);
                        });

                        await Future.delayed(const Duration(seconds: 1));

                        setState(() {
                          listLuaran.removeWhere((d) => d.uuid == luaran.uuid);
                          deletingIds.remove(luaran.uuid);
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
            return _BottomSheetAddLuaran(
              scrollController: scrollController,
              onAdd: (luaran) {
                Navigator.pop(context);
                setState(() {
                  listLuaran.add(luaran);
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
          "Luaran",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: listLuaran.isEmpty
            ? const NotFound()
            : ListView.builder(
                itemCount: listLuaran.length,
                itemBuilder: (context, index) {
                  final luaran = listLuaran[index];
                  final isDeleting = deletingIds.contains(luaran.uuid);
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            luaran.kategori,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            luaran.jenis,
                            style: TextStyle(
                              fontSize: 13,
                              color: luaran.jenis == ""
                                  ? Colors.blue
                                  : Colors.green,
                            ),
                          ),
                          if (luaran.kategori_luaran?.isNotEmpty ?? false)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: InfoRow(
                                icon: Icons.tag,
                                text: luaran.kategori_luaran ??
                                    'tidak ada luaran',
                              ),
                            ),
                          if (luaran.keterangan?.isNotEmpty ?? false)
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: InfoRow(
                                icon: Icons.info_outlined,
                                text:
                                    luaran.keterangan ?? 'tidak ada keterangan',
                              ),
                            ),
                          if (luaran.link?.isNotEmpty ?? false)
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: InfoRow(
                                icon: Icons.link,
                                text: luaran.link ?? 'tidak ada link',
                              ),
                            ),
                        ],
                      ),
                      trailing: isDeleting
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _onDeleteLuaran(luaran),
                            ),
                    ),
                  );
                },
              ),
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
class _BottomSheetAddLuaran extends StatefulWidget {
  final ScrollController scrollController;
  final Function(LuaranModel) onAdd;

  const _BottomSheetAddLuaran({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddLuaran> createState() => _BottomSheetAddLuaranState();
}

class _BottomSheetAddLuaranState extends State<_BottomSheetAddLuaran> {
  SlideStatus statusTambah = SlideStatus.idle;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController keteranganController = TextEditingController();
  final TextEditingController linkController = TextEditingController();

  List<DefaultOption> jenisOptions = [
    DefaultOption(uuid: 'wajib', label: 'Wajib'),
    DefaultOption(uuid: 'tambahan', label: 'Tambahan'),
  ];
  DefaultOption? jenis;

  List<KategoriModel> kategoriOptions = [
    KategoriModel(uuid: '1', label: 'kategori1'),
    KategoriModel(uuid: '2', label: 'kategori2'),
  ];
  KategoriModel? kategori;

  List<KategoriLuaranModel> kategoriLuaranOptions = [
    KategoriLuaranModel(uuid: '1a', label: 'hello', status: 'ok', ref: '1'),
    KategoriLuaranModel(uuid: '2a', label: 'world', status: 'reject', ref: '2'),
  ];
  KategoriLuaranModel? kategoriLuaran;

  List<KategoriLuaranModel> loadKategoriLuaranOptions(String uuidKategori) {
    return kategoriLuaranOptions
        .where((tema) => tema.ref == uuidKategori)
        .toList();
  }

  bool get isFormValid {
    // return _formKey.currentState?.validate() ?? false;
    return kategori != null && jenis != null;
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
          final luaran = LuaranModel(
            uuid: DateTime.now().millisecondsSinceEpoch.toString(),
            id_kategori: kategori?.uuid ?? '',
            kategori: kategori?.label ?? '',
            id_kategori_luaran: kategoriLuaran?.uuid ?? '',
            kategori_luaran: kategoriLuaran?.label ?? '',
            keterangan: keteranganController.text,
            link: linkController.text,
            jenis: jenis?.uuid ?? '',
          );

          widget.onAdd(luaran);
        });
      });
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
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
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  HeadBottomSheet(onClose: () {
                    Navigator.pop(context);
                  }),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Kategori",
                    requirement: true,
                    requirementSize: 12,
                  ),
                  kategoriOptions.isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada kategori yang tersedia')
                      : CustomRadio<KategoriModel>(
                          options: kategoriOptions,
                          selected: kategori,
                          onSelected: (value) {
                            setState(() {
                              kategori = value;
                              loadKategoriLuaranOptions(value.uuid);
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
                        ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Luaran",
                    requirementSize: 12,
                  ),
                  loadKategoriLuaranOptions(kategori?.uuid ?? '').isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada luaran yang tersedia')
                      : CustomRadio<KategoriLuaranModel>(
                          options:
                              loadKategoriLuaranOptions(kategori?.uuid ?? ''),
                          selected: kategoriLuaran,
                          onSelected: (value) {
                            setState(() {
                              kategoriLuaran = value;
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
                        ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Keterangan",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: keteranganController,
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) => setState(() {}),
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
                    title: "Link",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: linkController,
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "misal: drive.google.com",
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
                    title: "Jenis",
                    requirement: true,
                  ),
                  jenisOptions.isEmpty
                      ? const EmptyCustomRadio(
                          label: 'tidak ada jenis yang tersedia')
                      : CustomRadio<DefaultOption>(
                          options: jenisOptions,
                          selected: jenis,
                          onSelected: (value) {
                            setState(() {
                              jenis = value;
                            });
                          },
                          getLabel: (item) => item.label,
                          getUuid: (item) => item.uuid,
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
