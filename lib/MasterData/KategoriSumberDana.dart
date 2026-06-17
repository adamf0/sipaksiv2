import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Data/DefaultOption.dart';

class KategoriSumberDana extends StatefulWidget {
  const KategoriSumberDana({
    super.key,
    required this.title,
    required this.targetUrl,
  });

  final String title;
  final String targetUrl;

  @override
  State<KategoriSumberDana> createState() => _KategoriSumberDanaState();
}

class _KategoriSumberDanaState extends State<KategoriSumberDana> {
  final TextEditingController namaController = TextEditingController();

  DefaultOption? tipe;
  final TextEditingController tipeController = TextEditingController();

  SlideStatus statusUpdate = SlideStatus.idle;

  @override
  void initState() {
    super.initState();

    namaController.text = '';
    tipeController.text = tipe?.label ?? '';
  }

  @override
  void dispose() {
    namaController.dispose();
    tipeController.dispose();
    super.dispose();
  }

  bool isValid() {
    return namaController.text.isNotEmpty && tipeController.text.isNotEmpty;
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
            widget.title,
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
                Label(
                  title: "Nama",
                  requirement: true,
                ),
                TextFormField(
                  controller: namaController,
                  keyboardType: TextInputType.text,
                  onChanged: (value) {
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "misal: luar negri",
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
                  maxLines: 1,
                ),
                const SizedBox(height: 8),
                Label(
                  title: "Tipe",
                  requirement: true,
                ),
                TextFormField(
                  readOnly: true,
                  controller: tipeController,
                  onTap: () async {
                    final selected = await showModalBottomSheet<DefaultOption>(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      builder: (context) {
                        return _KategoriBottomSheet(
                          selectedKategori: tipe,
                        );
                      },
                    );

                    if (selected != null) {
                      setState(() {
                        tipe = selected;
                        tipeController.text = selected.label;
                      });
                    }
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Pilih tipe...",
                    hintStyle:
                        const TextStyle(fontSize: 14, color: Colors.grey),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 12,
                    ),
                    suffixIcon: tipeController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: Theme.of(context).primaryColor,
                            ),
                            onPressed: () {
                              setState(() {
                                tipeController.clear();
                                tipe = null;
                              });
                            },
                          )
                        : null,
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
                  maxLines: 1,
                ),
                const SizedBox(height: 8),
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

class _KategoriBottomSheet extends StatefulWidget {
  final DefaultOption? selectedKategori;

  const _KategoriBottomSheet({super.key, this.selectedKategori});

  @override
  State<_KategoriBottomSheet> createState() => _KategoriBottomSheetState();
}

class _KategoriBottomSheetState extends State<_KategoriBottomSheet> {
  final List<DefaultOption> allKategori = [
    DefaultOption(uuid: "internal", label: 'Internal'),
    DefaultOption(uuid: "nasional", label: 'Nasional'),
    DefaultOption(uuid: "internasional", label: 'Internasional'),
  ];

  String searchQuery = '';
  DefaultOption? selected;

  @override
  void initState() {
    super.initState();
    selected = widget.selectedKategori;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = allKategori
        .where((item) =>
            item.label.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        height: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tombol close kanan atas
            HeadBottomSheet(
              onClose: () {
                Navigator.pop(context);
              },
            ),

            // Search field
            TextFormField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.search),
                hintText: 'Cari tipe...',
                hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // List pilihan
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text("Tidak ada data"))
                  : ListView(
                      children: filtered.map((item) {
                        final isSelected = selected?.uuid == item.uuid;
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.blue.shade400
                                : Colors.white,
                            border: Border.all(
                              color: isSelected
                                  ? Colors.blue.shade400
                                  : Colors.grey.shade500,
                              width: 1.5,
                            ),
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
                                ? const Icon(Icons.check, color: Colors.white)
                                : null,
                            onTap: () {
                              Navigator.pop(context, item);
                            },
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
