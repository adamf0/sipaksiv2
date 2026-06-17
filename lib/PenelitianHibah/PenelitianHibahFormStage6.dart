import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/MahasiswaCardItem.dart';
import 'package:sipaksi/PenelitianHibah/Data/MahasiswaModel.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/NoMember.dart';
import 'package:sipaksi/ShareKernel/Component/NotFound.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage6 extends StatefulWidget {
  const PenelitianHibahFormStage6({super.key});

  @override
  State<PenelitianHibahFormStage6> createState() =>
      _PenelitianHibahFormStage6State();
}

class _PenelitianHibahFormStage6State extends State<PenelitianHibahFormStage6> {
  SlideStatus statusUpdate = SlideStatus.idle;

  List<MahasiswaModel> listMahasiswa = [
    MahasiswaModel(
        uuid: "1",
        nim: "065117251",
        nama: "adam furqon",
        fakultas: "MIPA",
        prodi: "ilmu komputer",
        jenisKelamin: "L"),
    MahasiswaModel(
        uuid: "2",
        nim: "065117252",
        nama: "hello",
        fakultas: "MIPA",
        prodi: "ilmu komputer",
        jenisKelamin: "P"),
  ];

  Set<String> deletingIds = {};

  void _onDeleteMahasiswa(MahasiswaModel mahasiswa) async {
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
                    "Yakin ingin mengeluarkan ${mahasiswa.nama} sebagai anggota?",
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
                          deletingIds.add(mahasiswa.uuid);
                        });

                        // Simulasi API delete
                        await Future.delayed(const Duration(seconds: 2));

                        // Hapus dari list
                        setState(() {
                          listMahasiswa
                              .removeWhere((d) => d.uuid == mahasiswa.uuid);
                          deletingIds.remove(mahasiswa.uuid);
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
            return _BottomSheetAddMahasiswa(
              scrollController: scrollController,
              onAdd: (mahasiswa) {
                Navigator.pop(context);
                setState(() {
                  listMahasiswa.add(mahasiswa);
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
          "Anggota Penelitian (Mahasiswa)",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: listMahasiswa.length > 0
            ? ListView.builder(
                itemCount: listMahasiswa.length,
                itemBuilder: (context, index) {
                  final mahasiswa = listMahasiswa[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MahasiswaCardItem.deletable(
                      mahasiswa: mahasiswa,
                      isDeleting: deletingIds.contains(mahasiswa.uuid),
                      onDelete: () => _onDeleteMahasiswa(mahasiswa),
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

class _BottomSheetAddMahasiswa extends StatefulWidget {
  final ScrollController scrollController;
  final Function(MahasiswaModel) onAdd;

  const _BottomSheetAddMahasiswa({
    required this.scrollController,
    required this.onAdd,
  });

  @override
  State<_BottomSheetAddMahasiswa> createState() =>
      _BottomSheetAddMahasiswaState();
}

class _BottomSheetAddMahasiswaState extends State<_BottomSheetAddMahasiswa> {
  TextEditingController searchController = TextEditingController();
  List<MahasiswaModel> allMahasiswa = [];
  List<MahasiswaModel> filteredMahasiswa = [];

  @override
  void initState() {
    super.initState();

    allMahasiswa = [
      MahasiswaModel(
        uuid: "3",
        nim: "065117253",
        nama: "Dr. Anisa Putri",
        fakultas: "FIK",
        prodi: "Sistem Informasi",
        jenisKelamin: "P",
      ),
      MahasiswaModel(
        uuid: "4",
        nim: "065117254",
        nama: "Budi Santoso",
        fakultas: "FT",
        prodi: "Teknik Mesin",
        jenisKelamin: "L",
      ),
      MahasiswaModel(
        uuid: "5",
        nim: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      MahasiswaModel(
        uuid: "6",
        nim: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      MahasiswaModel(
        uuid: "7",
        nim: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      MahasiswaModel(
        uuid: "8",
        nim: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
      MahasiswaModel(
        uuid: "9",
        nim: "065117255",
        nama: "Citra Larasati",
        fakultas: "FEB",
        prodi: "Manajemen",
        jenisKelamin: "P",
      ),
    ];

    filteredMahasiswa = allMahasiswa;
  }

  void _search(String query) {
    setState(() {
      filteredMahasiswa = allMahasiswa
          .where((d) =>
              d.nama.toLowerCase().contains(query.toLowerCase()) ||
              d.nim.toLowerCase().contains(query.toLowerCase()))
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
                  hintText: "Cari mahasiswa berdasarkan NIM atau Nama",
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
              //       hintText: "Cari mahasiswa berdasarkan nim atau Nama",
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
                child: filteredMahasiswa.length > 0
                    ? ListView.builder(
                        controller: widget.scrollController,
                        itemCount: filteredMahasiswa.length,
                        itemBuilder: (context, index) {
                          final mahasiswa = filteredMahasiswa[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: MahasiswaCardItem.addable(
                              mahasiswa: mahasiswa,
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
