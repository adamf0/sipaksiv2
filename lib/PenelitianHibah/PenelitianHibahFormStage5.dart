import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/DosenCardItem.dart';
import 'package:sipaksi/PenelitianHibah/Data/DosenModel.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/NoMember.dart';
import 'package:sipaksi/ShareKernel/Component/NotFound.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage5 extends StatefulWidget {
  const PenelitianHibahFormStage5({super.key});

  @override
  State<PenelitianHibahFormStage5> createState() =>
      _PenelitianHibahFormStage5State();
}

class _PenelitianHibahFormStage5State extends State<PenelitianHibahFormStage5> {
  SlideStatus statusUpdate = SlideStatus.idle;

  List<DosenModel> listDosen = [
    DosenModel(
        uuid: "1",
        nidn: "065117251",
        nama: "adam furqon",
        fakultas: "MIPA",
        prodi: "ilmu komputer",
        jenisKelamin: "L"),
    DosenModel(
        uuid: "2",
        nidn: "065117252",
        nama: "hello",
        fakultas: "MIPA",
        prodi: "ilmu komputer",
        jenisKelamin: "P"),
  ];

  Set<String> deletingIds = {};

  void _onDeleteDosen(DosenModel dosen) async {
    // Tampilkan konfirmasi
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
                    "Yakin ingin mengeluarkan ${dosen.nama} sebagai anggota?",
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

                        // Set state loading
                        setState(() {
                          deletingIds.add(dosen.uuid);
                        });

                        // Simulasi API delete
                        await Future.delayed(const Duration(seconds: 2));

                        // Hapus dari list
                        setState(() {
                          listDosen.removeWhere((d) => d.uuid == dosen.uuid);
                          deletingIds.remove(dosen.uuid);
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
            return _BottomSheetAddDosen(
              scrollController: scrollController,
              onAdd: (dosen) {
                Navigator.pop(context);
                setState(() {
                  listDosen.add(dosen);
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
          "Anggota Penelitian (Dosen)",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: listDosen.length > 0
            ? ListView.builder(
                itemCount: listDosen.length,
                itemBuilder: (context, index) {
                  final dosen = listDosen[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DosenCardItem.deletable(
                      dosen: dosen,
                      isDeleting: deletingIds.contains(dosen.uuid),
                      onDelete: () => _onDeleteDosen(dosen),
                    ),
                  );
                },
              )
            : const NoMember(),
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

class _BottomSheetAddDosen extends StatefulWidget {
  final ScrollController scrollController;
  final Function(DosenModel) onAdd;

  const _BottomSheetAddDosen({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddDosen> createState() => _BottomSheetAddDosenState();
}

class _BottomSheetAddDosenState extends State<_BottomSheetAddDosen> {
  TextEditingController searchController = TextEditingController();
  List<DosenModel> allDosen = [];
  List<DosenModel> filteredDosen = [];

  @override
  void initState() {
    super.initState();

    allDosen = [
      DosenModel(
        uuid: "3",
        nidn: "065117253",
        nama: "Dr. Anisa Putri",
        fakultas: "FIK",
        prodi: "Sistem Informasi",
        jenisKelamin: "P",
      ),
      DosenModel(
        uuid: "4",
        nidn: "065117254",
        nama: "Budi Santoso",
        fakultas: "FT",
        prodi: "Teknik Mesin",
        jenisKelamin: "L",
      ),
      DosenModel(
        uuid: "5",
        nidn: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      DosenModel(
        uuid: "6",
        nidn: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      DosenModel(
        uuid: "7",
        nidn: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      DosenModel(
        uuid: "8",
        nidn: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      DosenModel(
        uuid: "9",
        nidn: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
    ];

    filteredDosen = allDosen;
  }

  void _search(String query) {
    setState(() {
      filteredDosen = allDosen
          .where((d) =>
              d.nama.toLowerCase().contains(query.toLowerCase()) ||
              d.nidn.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 40),
              HeadBottomSheet(onClose: () {
                Navigator.pop(context);
              }),
              TextFormField(
                controller: searchController,
                onChanged: _search,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Cari dosen berdasarkan NIDN atau Nama",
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
                maxLines: 1,
              ),

              // Container(
              //   height: 40,
              //   child: TextField(
              //     controller: searchController,
              //     onChanged: _search,
              //     decoration: InputDecoration(
              //       filled: true,
              //       fillColor: Colors.white,
              //       hintText: "Cari dosen berdasarkan NIDN atau Nama",
              //       hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
              //       prefixIcon: const Icon(Icons.search),
              //       contentPadding: const EdgeInsets.symmetric(
              //         vertical: 0,
              //         horizontal: 12,
              //       ),
              //       border: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(12),
              //         borderSide: const BorderSide(color: Colors.grey, width: 1),
              //       ),
              //       enabledBorder: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(12),
              //         borderSide: const BorderSide(color: Colors.grey, width: 1),
              //       ),
              //       focusedBorder: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(12),
              //         borderSide: const BorderSide(color: Colors.blue, width: 2),
              //       ),
              //     ),
              //   ),
              // ),
              const SizedBox(height: 16),
              Expanded(
                child: filteredDosen.length > 0
                    ? ListView.builder(
                        controller: widget.scrollController,
                        itemCount: filteredDosen.length,
                        itemBuilder: (context, index) {
                          final dosen = filteredDosen[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: DosenCardItem.addable(
                              dosen: dosen,
                              onAdd: () => () {},
                            ),
                          );
                        },
                      )
                    : const NotFound(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
