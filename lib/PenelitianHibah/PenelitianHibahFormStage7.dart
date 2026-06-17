import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Data/NonDosenModel.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/NoMember.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage7 extends StatefulWidget {
  const PenelitianHibahFormStage7({super.key});

  @override
  State<PenelitianHibahFormStage7> createState() =>
      _PenelitianHibahFormStage7State();
}

class _PenelitianHibahFormStage7State extends State<PenelitianHibahFormStage7> {
  List<NonDosenModel> listNonDosen = [];

  Set<String> deletingIds = {};

  void _onDeleteNonDosen(NonDosenModel nonDosen) async {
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
                    "Yakin ingin menghapus ${nonDosen.nama} dari daftar?",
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
                          deletingIds.add(nonDosen.uuid);
                        });

                        await Future.delayed(const Duration(seconds: 1));

                        setState(() {
                          listNonDosen
                              .removeWhere((d) => d.uuid == nonDosen.uuid);
                          deletingIds.remove(nonDosen.uuid);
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
            return _BottomSheetAddNonDosen(
              scrollController: scrollController,
              onAdd: (nonDosen) {
                Navigator.pop(context);
                setState(() {
                  listNonDosen.add(nonDosen);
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
          "Anggota Penelitian (Non-Dosen)",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: listNonDosen.isEmpty
            ? const NoMember()
            : ListView.builder(
                itemCount: listNonDosen.length,
                itemBuilder: (context, index) {
                  final nonDosen = listNonDosen[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(nonDosen.nama),
                      subtitle: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.badge,
                                color: Colors.grey,
                                size: 14,
                              ),
                              SizedBox(width: 8),
                              Text(
                                (nonDosen.nomorIdentitas?.isNotEmpty ?? false)
                                    ? nonDosen.nomorIdentitas!
                                    : "tidak ada info identitas",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.location_city,
                                color: Colors.grey,
                                size: 14,
                              ),
                              SizedBox(width: 8),
                              Text(
                                (nonDosen.afiliasi?.isNotEmpty ?? false)
                                    ? nonDosen.afiliasi!
                                    : "tidak ada info afiliasi",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                      trailing: deletingIds.contains(nonDosen.uuid)
                          ? Container(
                              child: const CircularProgressIndicator(),
                              width: 24,
                              height: 24,
                            )
                          : IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _onDeleteNonDosen(nonDosen),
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
class _BottomSheetAddNonDosen extends StatefulWidget {
  final ScrollController scrollController;
  final Function(NonDosenModel) onAdd;

  const _BottomSheetAddNonDosen({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddNonDosen> createState() =>
      _BottomSheetAddNonDosenState();
}

class _BottomSheetAddNonDosenState extends State<_BottomSheetAddNonDosen> {
  final TextEditingController nomorIdentitasController =
      TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController afiliasiController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  SlideStatus statusTambah = SlideStatus.idle;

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
          final nonDosen = NonDosenModel(
            uuid: DateTime.now().millisecondsSinceEpoch.toString(),
            nomorIdentitas: nomorIdentitasController.text,
            nama: namaController.text,
            afiliasi: afiliasiController.text,
          );

          widget.onAdd(nonDosen);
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
    namaController.dispose();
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const Label(
                    title: "Nomor Identitas",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: nomorIdentitasController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "misal: 0123456789",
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
                  const Label(
                    title: "Nama",
                    requirement: true,
                  ),
                  TextFormField(
                    controller: namaController,
                    validator: (value) {
                      if (value == null || value.length < 3) {
                        return 'Nama tidak valid';
                      }
                      return null;
                    },
                    onChanged: (value) => setState(() {}),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "misal: kevin sanjaya",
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
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.red, width: 1),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.red, width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Label(
                    title: "Afiliasi",
                    requirementSize: 12,
                  ),
                  TextFormField(
                    controller: afiliasiController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "misal: PT.Telkom",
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
                    onUnlockRequested: _submit,
                    enabled: isFormValid,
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
