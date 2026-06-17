import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Data/DokumenKontrakModel.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/NotFound.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage12 extends StatefulWidget {
  const PenelitianHibahFormStage12({super.key});

  @override
  State<PenelitianHibahFormStage12> createState() =>
      _PenelitianHibahFormStage12State();
}

class _PenelitianHibahFormStage12State
    extends State<PenelitianHibahFormStage12> {
  List<DokumenKontrakModel> listDokumen = [];

  Set<String> deletingIds = {};

  void _onDeleteDokumen(DokumenKontrakModel dokumen) async {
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
                    "Yakin ingin menghapus dokumen kontrak dari daftar?",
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
                          deletingIds.add(dokumen.uuid);
                        });

                        await Future.delayed(const Duration(seconds: 1));

                        setState(() {
                          listDokumen
                              .removeWhere((d) => d.uuid == dokumen.uuid);
                          deletingIds.remove(dokumen.uuid);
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

  void _onDownloadDokumen(DokumenKontrakModel dokumen) async {}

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
            return _BottomSheetAddDokumenKontrak(
              scrollController: scrollController,
              onAdd: (dokumen) {
                Navigator.pop(context);
                setState(() {
                  listDokumen.add(dokumen);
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
          "Dokumen Kontrak",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: listDokumen.isEmpty
            ? const NotFound()
            : ListView.builder(
                itemCount: listDokumen.length,
                itemBuilder: (context, index) {
                  final dokumen = listDokumen[index];
                  final isDeleting = deletingIds.contains(dokumen.uuid);
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Berkas ${index + 1}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: InfoRow(
                              icon: Icons.link,
                              text: dokumen.url_berkas.isNotEmpty
                                  ? dokumen.url_berkas
                                  : "tidak ada url berkas",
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
                              onPressed: () => _onDeleteDokumen(dokumen),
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
class _BottomSheetAddDokumenKontrak extends StatefulWidget {
  final ScrollController scrollController;
  final Function(DokumenKontrakModel) onAdd;

  const _BottomSheetAddDokumenKontrak({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddDokumenKontrak> createState() =>
      _BottomSheetAddDokumenKontrakState();
}

class _BottomSheetAddDokumenKontrakState
    extends State<_BottomSheetAddDokumenKontrak> {
  SlideStatus statusTambah = SlideStatus.idle;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController urlBerkasController = TextEditingController();

  bool get isFormValid {
    return _formKey.currentState?.validate() ?? false;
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
          final dokumen = DokumenKontrakModel(
            uuid: DateTime.now().millisecondsSinceEpoch.toString(),
            url_berkas: urlBerkasController.text,
          );

          widget.onAdd(dokumen);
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
                    title: "Link Dokumen Kontrak",
                    requirementSize: 12,
                    requirement: true,
                  ),
                  TextFormField(
                    controller: urlBerkasController,
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return 'Link tidak boleh kosong';
                    //   }
                    //   return null;
                    // },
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
