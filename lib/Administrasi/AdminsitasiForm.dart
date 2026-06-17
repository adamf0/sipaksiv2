import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/ShareKernel/Component/SeparatorWithText.dart';
import 'package:sipaksi/Administrasi/PenilaianForm.dart';
import 'package:sipaksi/PenelitianHibah/Data/DokumenKontrakModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/DokumenPendukungModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/DosenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/LuaranModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/MahasiswaModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/NonDosenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RabModel.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Component/WebViewPage.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianProvider.dart';
import 'package:sipaksi/ShareKernel/Formatter/DateFormatter.dart';
import 'package:sipaksi/ShareKernel/Formatter/MoneyFormatter.dart' as mf;

class AdminsitasiForm extends StatefulWidget {
  const AdminsitasiForm({
    super.key,
  });

  @override
  State<AdminsitasiForm> createState() => _AdminsitasiFormState();
}

class _AdminsitasiFormState extends State<AdminsitasiForm> {
  List<Widget> tabs = <Widget>[
    Tab(text: "Pengajuan"),
    Tab(text: "Administrasi"),
  ];
  String judul =
      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
      "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
      "when an unknown printer took a galley of type and scrambled it to make a type specimen book.";

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  // int? mf.parseCurrency(String text) {
  //   final clean = text.replaceAll(RegExp(r'[^0-9]'), '');
  //   if (clean.isEmpty) return null;
  //   return int.tryParse(clean);
  // }

  @override
  Widget build(BuildContext context) {
    final penelitianProvider = context.read<PenelitianProvider>();

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: Colors.blue.shade300,
          centerTitle: true,
          title: const Text(
            "Administrasi",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TabBar (pindah ke body)
            Container(
              color: Colors.blue.shade300,
              child: TabBar(
                isScrollable: true,
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: tabs,
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  // Tab 0: Pengajuan
                  SingleChildScrollView(
                    // Wrap with SingleChildScrollView for scrollable content
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Column(
                        children: [
                          DataPenelitian(
                            judul: penelitianProvider.data?.judul ??
                                "Tidak diketahui",
                            tanggal: formatTanggalFromString(
                                penelitianProvider.data?.tanggal),
                          ),
                          const SizedBox(height: 10),
                          DataSkema(
                            kelompokSkema:
                                penelitianProvider.data?.kelompokSkema.label ??
                                    "Tidak diketahui",
                            tkt: (penelitianProvider.data?.tkt ?? 0).toString(),
                            kategoriTkt:
                                penelitianProvider.data?.kategoriTkt.label ??
                                    "Tidak diketahui",
                          ),
                          const SizedBox(height: 10),
                          DataFokusPenelitian(
                            bidangFokus:
                                penelitianProvider.data?.bidangFokus?.label ??
                                    "Tidak diketahui",
                            tema: penelitianProvider.data?.tema?.label ??
                                "Tidak diketahui",
                            topik: penelitianProvider.data?.topik?.label ??
                                "Tidak diketahui",
                            prioritasRiset: penelitianProvider
                                    .data?.prioritasRiset?.label ??
                                "Tidak diketahui",
                          ),
                          const SizedBox(height: 10),
                          DataRumpun(
                            rumpunIlmu1:
                                penelitianProvider.data?.rumpunIlmu1?.label ??
                                    "Tidak diketahui",
                            rumpunIlmu2:
                                penelitianProvider.data?.rumpunIlmu2?.label ??
                                    "Tidak diketahui",
                            rumpunIlmu3:
                                penelitianProvider.data?.rumpunIlmu3?.label ??
                                    "Tidak diketahui",
                          ),
                          const SizedBox(height: 10),
                          DataProposal(
                            link: "https://google.com",
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(text: "Data Anggota Dosen"),
                          const SizedBox(height: 10),
                          DataDosen(
                            listDosen: [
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
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(
                              text: "Data Anggota Mahasiswa"),
                          const SizedBox(height: 10),
                          DataMahasiswa(
                            listMahasiswa: [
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
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(text: "Data Anggota Lainnya"),
                          const SizedBox(height: 10),
                          DataLainnya(
                            listLainnya: [
                              NonDosenModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                nomorIdentitas: null,
                                nama: "kevin",
                                afiliasi: null,
                              ),
                              NonDosenModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                nomorIdentitas: "1234567",
                                nama: "sanjaya",
                                afiliasi: "niversitas tokyo",
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(text: "Data Luaran"),
                          const SizedBox(height: 10),
                          DataLuaran(
                            listLuaran: [
                              LuaranModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                id_kategori: '1',
                                kategori: 'video penelitian',
                                id_kategori_luaran: null,
                                kategori_luaran: null,
                                keterangan: 'publish',
                                link: "https://google.com",
                                jenis: 'wajib',
                              ),
                              LuaranModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                id_kategori: '1',
                                kategori: 'jurnal penelitian',
                                id_kategori_luaran: null,
                                kategori_luaran: null,
                                keterangan: 'sinta1',
                                // link: "https://google.com",
                                jenis: 'tambahan',
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(text: "Data Rab"),
                          const SizedBox(height: 10),
                          DataRab(
                            listRab: [
                              RabModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                id_kelompk_rab: '1',
                                kelompok_rab: 'lainnya',
                                id_komponen: null,
                                komponen: null,
                                item: 1,
                                id_satuan: null,
                                satuan: null,
                                harga_satuan: mf.parseCurrency("1000000"),
                                total: mf.parseCurrency("1000000") ?? 0,
                              ),
                              RabModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                id_kelompk_rab: '1',
                                kelompok_rab: 'lainnya',
                                id_komponen: null,
                                komponen: null,
                                item: 1,
                                id_satuan: null,
                                satuan: null,
                                harga_satuan: null,
                                total: mf.parseCurrency("1000000") ?? 0,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(
                              text: "Data Dokumen Pendukung"),
                          const SizedBox(height: 10),
                          DataPendukung(
                            listPendukung: [
                              DokumenPendukungModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                url_mitra: "https://google.com",
                                kategori: "mitra A",
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          const SeparatorWithText(text: "Data Kontrak"),
                          const SizedBox(height: 10),
                          DataKontrak(
                            listKontrak: [
                              DokumenKontrakModel(
                                uuid: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toString(),
                                url_berkas: "https://google.com",
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  PenilaianForm(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DataKontrak extends StatelessWidget {
  const DataKontrak({
    super.key,
    required this.listKontrak,
  });

  final List<DokumenKontrakModel> listKontrak;

  void _openLink(BuildContext context, String? link) {
    if (link == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return SafeArea(
          child: WebViewPage(
            title: "Dokumen Kontrak",
            link: link,
            acceptRule: false,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listKontrak.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final kontrak = listKontrak[index];
          return Container(
            width: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(
                  icon: Icons.link,
                  text: "URL Berkas",
                ),
                Text(
                  kontrak.url_berkas.isNotEmpty
                      ? kontrak.url_berkas
                      : "tidak ada informasi link",
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (kontrak.url_berkas.isNotEmpty)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () => _openLink(context, kontrak.url_berkas),
                      child: const Text("Buka Link"),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataKontrak extends StatelessWidget {
//   const DataKontrak({
//     super.key,
//     required this.listKontrak,
//   });

//   final List<DokumenKontrakModel> listKontrak;

//   void _openLink(BuildContext context, String? link) {
//     if (link == null) return;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: false,
//       enableDrag: false,
//       builder: (context) {
//         return SafeArea(
//           child: WebViewPage(
//             title: "Dokumen Kontrak",
//             link: link,
//             acceptRule: false,
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: GridView.builder(
//         scrollDirection: Axis.horizontal,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1, // 1 baris tetap horizontal
//           mainAxisSpacing: 12,
//           childAspectRatio: 180 / 180, // width / height
//         ),
//         itemCount: listKontrak.length,
//         itemBuilder: (context, index) {
//           final kontrak = listKontrak[index];
//           return Container(
//             width: 300,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const InfoRow(icon: Icons.link, text: "URL Berkas"),
//                 Text(
//                   kontrak.url_berkas.isNotEmpty
//                       ? kontrak.url_berkas
//                       : "tidak ada informasi link",
//                   style: const TextStyle(
//                       fontWeight: FontWeight.w300, fontSize: 12),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 if (kontrak.url_berkas.isNotEmpty)
//                   Align(
//                     alignment: Alignment.bottomRight,
//                     child: TextButton(
//                       onPressed: () => _openLink(context, kontrak.url_berkas),
//                       child: const Text("Buka Link"),
//                     ),
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class DataPendukung extends StatelessWidget {
  const DataPendukung({
    super.key,
    required this.listPendukung,
  });

  final List<DokumenPendukungModel> listPendukung;

  void _openLink(BuildContext context, String? link) {
    if (link == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return SafeArea(
          child: WebViewPage(
            title: "Dokumen Pendukung",
            link: link,
            acceptRule: false,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listPendukung.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final dokumen = listPendukung[index];
          return Container(
            width: 220,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(
                  icon: Icons.category,
                  text: "Kategori",
                ),
                Text(
                  dokumen.kategori,
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Colors.blue.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                const InfoRow(
                  icon: Icons.link,
                  text: "URL Mitra",
                ),
                Text(
                  dokumen.url_mitra.isNotEmpty
                      ? dokumen.url_mitra
                      : "tidak ada informasi link mitra",
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (dokumen.url_mitra.isNotEmpty)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () => _openLink(context, dokumen.url_mitra),
                      child: const Text("Buka Link"),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataPendukung extends StatelessWidget {
//   const DataPendukung({
//     super.key,
//     required this.listPendukung,
//   });

//   final List<DokumenPendukungModel> listPendukung;

//   void _openLink(BuildContext context, String? link) {
//     if (link == null) return;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: false,
//       enableDrag: false,
//       builder: (context) {
//         return SafeArea(
//           child: WebViewPage(
//             title: "Dokumen Pendukung",
//             link: link,
//             acceptRule: false,
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: GridView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: listPendukung.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1, // satu baris
//           mainAxisSpacing: 12,
//           childAspectRatio: 180 / 180, // width / height
//         ),
//         itemBuilder: (context, index) {
//           final dokumen = listPendukung[index];
//           return Container(
//             width: 300,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const InfoRow(icon: Icons.category, text: "Kategori"),
//                 Text(
//                   dokumen.kategori,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                     color: Colors.blue.shade700,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(icon: Icons.link, text: "URL Mitra"),
//                 Text(
//                   dokumen.url_mitra.isNotEmpty
//                       ? dokumen.url_mitra
//                       : "tidak ada informasi link mitra",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 if (dokumen.url_mitra.isNotEmpty)
//                   Align(
//                     alignment: Alignment.bottomRight,
//                     child: TextButton(
//                       onPressed: () => _openLink(context, dokumen.url_mitra),
//                       child: const Text("Buka Link"),
//                     ),
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class DataRab extends StatelessWidget {
  const DataRab({
    super.key,
    required this.listRab,
  });

  final List<RabModel> listRab;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listRab.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final rab = listRab[index];
          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoRow(icon: Icons.group_work, text: "Kelompok RAB"),
                Text(
                  rab.kelompok_rab,
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Colors.blue.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                InfoRow(icon: Icons.widgets, text: "Komponen"),
                Text(
                  rab.komponen ?? "-",
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                InfoRow(icon: Icons.format_list_numbered, text: "Item"),
                Text(
                  rab.item.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                InfoRow(icon: Icons.attach_money, text: "Harga Satuan"),
                Text(
                  mf.formatRupiah(rab.harga_satuan?.toDouble()),
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                InfoRow(icon: Icons.calculate, text: "Total"),
                Text(
                  mf.formatRupiah(rab.total.toDouble()),
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataRab extends StatelessWidget {
//   const DataRab({
//     super.key,
//     required this.listRab,
//   });

//   final List<RabModel> listRab;

//   String mf.formatRupiah(double? amount) {
//     if (amount == null) return "-";
//     final formatter = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: 'Rp ',
//       decimalDigits: 0,
//     );
//     return formatter.format(amount);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 260,
//       child: GridView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: listRab.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1,
//           mainAxisSpacing: 12,
//           childAspectRatio: 300 / 260, // width / height
//         ),
//         itemBuilder: (context, index) {
//           final rab = listRab[index];
//           return Container(
//             width: 300,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 InfoRow(icon: Icons.group_work, text: "Kelompok RAB"),
//                 Text(
//                   rab.kelompok_rab,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                     color: Colors.blue.shade700,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 InfoRow(icon: Icons.widgets, text: "Komponen"),
//                 Text(
//                   rab.komponen ?? "-",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 InfoRow(icon: Icons.format_list_numbered, text: "Item"),
//                 Text(
//                   rab.item.toString(),
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 InfoRow(icon: Icons.attach_money, text: "Harga Satuan"),
//                 Text(
//                   mf.formatRupiah(rab.harga_satuan?.toDouble()),
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 InfoRow(icon: Icons.calculate, text: "Total"),
//                 Text(
//                   mf.formatRupiah(rab.total.toDouble()),
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class DataLuaran extends StatelessWidget {
  const DataLuaran({
    super.key,
    required this.listLuaran,
  });

  final List<LuaranModel> listLuaran;

  void _openLink(BuildContext context, String? link) {
    if (link == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return SafeArea(
          child: WebViewPage(
            title: "Luaran",
            link: link,
            acceptRule: false,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listLuaran.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final luaran = listLuaran[index];
          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(
                  icon: Icons.category,
                  text: "Kategori",
                ),
                Text(
                  luaran.kategori,
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Colors.blue.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                const InfoRow(
                  icon: Icons.description,
                  text: "Keterangan",
                ),
                Text(
                  luaran.keterangan ?? "tidak ada informasi keterangan",
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                const InfoRow(
                  icon: Icons.link,
                  text: "Link",
                ),
                Text(luaran.link ?? "tidak ada informasi link",
                    style: const TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                const InfoRow(
                  icon: Icons.rule,
                  text: "Jenis",
                ),
                Text(
                  luaran.jenis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                  ),
                ),
                if (luaran.link != null)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () => _openLink(context, luaran.link),
                      child: const Text("Buka Link"),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataLuaran extends StatelessWidget {
//   const DataLuaran({
//     super.key,
//     required this.listLuaran,
//   });

//   final List<LuaranModel> listLuaran;

//   void _openLink(BuildContext context, String? link) {
//     if (link == null) return;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: false,
//       enableDrag: false,
//       builder: (context) {
//         return SafeArea(
//           child: WebViewPage(
//             title: "Luaran",
//             link: link,
//             acceptRule: false,
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 240,
//       child: GridView.builder(
//         scrollDirection: Axis.horizontal,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1, // 1 baris tetap horizontal
//           mainAxisSpacing: 12,
//           childAspectRatio: 250 / 240, // sesuai width item / height
//         ),
//         itemCount: listLuaran.length,
//         itemBuilder: (context, index) {
//           final luaran = listLuaran[index];
//           return Container(
//             width: 250,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const InfoRow(icon: Icons.category, text: "Kategori"),
//                 Text(
//                   luaran.kategori,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                     color: Colors.blue.shade700,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(icon: Icons.description, text: "Keterangan"),
//                 Text(
//                   luaran.keterangan ?? "tidak ada informasi keterangan",
//                   style: const TextStyle(
//                       fontWeight: FontWeight.w300, fontSize: 12),
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(icon: Icons.link, text: "Link"),
//                 Text(
//                   luaran.link ?? "tidak ada informasi link",
//                   style: const TextStyle(
//                       fontWeight: FontWeight.w300, fontSize: 12),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(icon: Icons.rule, text: "Jenis"),
//                 Text(
//                   luaran.jenis,
//                   style: const TextStyle(
//                       fontWeight: FontWeight.w300, fontSize: 12),
//                 ),
//                 if (luaran.link != null)
//                   Align(
//                     alignment: Alignment.bottomRight,
//                     child: TextButton(
//                       onPressed: () => _openLink(context, luaran.link),
//                       child: const Text("Buka Link"),
//                     ),
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class DataProposal extends StatelessWidget {
  const DataProposal({
    super.key,
    required this.link,
  });

  final String link;

  void _openDocument(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return SafeArea(
          child: WebViewPage(
            title: "Proposal",
            link: link,
            urlConfig:
                "https://drive.google.com/uc?export=download&id=1t02sTE7M8LyHqgakffrgiRemgNChYN8y",
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Proposal Link",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            link,
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.bottomRight,
            child: TextButton(
              onPressed: () => _openDocument(context),
              child: const Text("Buka Dokumen"),
            ),
          ),
        ],
      ),
    );
  }
}

class DataLainnya extends StatelessWidget {
  const DataLainnya({
    super.key,
    required this.listLainnya,
  });

  final List<NonDosenModel> listLainnya;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200, // atur tinggi card
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listLainnya.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final lainnya = listLainnya[index];
          return Container(
            width: 250, // lebar tiap kartu
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(icon: Icons.person, text: "Nama"),
                Text(lainnya.nama,
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.credit_card, text: "Nomor Identitas"),
                Text(lainnya.nomorIdentitas ?? "Tidak ada nomor identitas",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.groups, text: "Afiliasi"),
                Text(lainnya.afiliasi ?? "Tidak ada afiliasi",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataLainnya extends StatelessWidget {
//   const DataLainnya({
//     super.key,
//     required this.listLainnya,
//   });

//   final List<NonDosenModel> listLainnya;

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 200, // tinggi card tetap
//       child: GridView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: listLainnya.length,
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 1, // 1 baris horizontal
//           mainAxisSpacing: 12,
//           childAspectRatio: 250 / 200, // width / height item
//         ),
//         itemBuilder: (context, index) {
//           final lainnya = listLainnya[index];
//           return Container(
//             width: 250,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const InfoRow(
//                   icon: Icons.person,
//                   text: "Nama",
//                 ),
//                 Text(
//                   lainnya.nama,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(
//                   icon: Icons.credit_card,
//                   text: "Nomor Identitas",
//                 ),
//                 Text(
//                   lainnya.nomorIdentitas ?? "Tidak ada nomor identitas",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const InfoRow(
//                   icon: Icons.groups,
//                   text: "Afiliasi",
//                 ),
//                 Text(
//                   lainnya.afiliasi ?? "Tidak ada afiliasi",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

class DataMahasiswa extends StatelessWidget {
  const DataMahasiswa({
    super.key,
    required this.listMahasiswa,
  });

  final List<MahasiswaModel> listMahasiswa;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listMahasiswa.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final mahasiswa = listMahasiswa[index];
          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(icon: Icons.person, text: "Nama"),
                Text(mahasiswa.nama,
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.credit_card, text: "NIM"),
                Text(mahasiswa.nim,
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.apartment, text: "Fakultas"),
                Text(mahasiswa.fakultas ?? "fakultas tidak ditemukan",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.school, text: "Prodi"),
                Text(mahasiswa.prodi ?? "prodi tidak ditemukan",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.wc, text: "Jenis Kelamin"),
                Text(mahasiswa.jenisKelamin == "P" ? "Perempuan" : "Laki-laki",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataMahasiswa extends StatelessWidget {
//   const DataMahasiswa({super.key, required this.listMahasiswa});
//   final List<MahasiswaModel> listMahasiswa;

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final crossAxisCount = (width / 200).floor().clamp(1, 6);

//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: const EdgeInsets.all(0),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: crossAxisCount,
//         childAspectRatio: 0.8,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemCount: listMahasiswa.length,
//       itemBuilder: (context, index) {
//         final mahasiswa = listMahasiswa[index];
//         return Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             boxShadow: [
//               BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const InfoRow(
//                 icon: Icons.person,
//                 text: "Nama",
//               ),
//               Text(
//                 mahasiswa.nama,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.credit_card,
//                 text: "NIM",
//               ),
//               Text(
//                 mahasiswa.nim,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.apartment,
//                 text: "Fakultas",
//               ),
//               Text(
//                 mahasiswa.fakultas ?? "fakultas tidak ditemukan",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.school,
//                 text: "Prodi",
//               ),
//               Text(
//                 mahasiswa.prodi ?? "prodi tidak ditemukan",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.wc,
//                 text: "Jenis Kelamin",
//               ),
//               Text(
//                 mahasiswa.jenisKelamin == "P" ? "Perempuan" : "Laki-laki",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

class DataDosen extends StatelessWidget {
  const DataDosen({
    super.key,
    required this.listDosen,
  });

  final List<DosenModel> listDosen;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: listDosen.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final dosen = listDosen[index];
          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const InfoRow(icon: Icons.person, text: "Nama"),
                Text(dosen.nama,
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.badge, text: "NIDN"),
                Text(dosen.nidn,
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.apartment, text: "Fakultas"),
                Text(dosen.fakultas ?? "fakultas tidak ditemukan",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.school, text: "Prodi"),
                Text(dosen.prodi ?? "prodi tidak ditemukan",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
                const SizedBox(height: 8),
                const InfoRow(icon: Icons.wc, text: "Jenis Kelamin"),
                Text(dosen.jenisKelamin == "P" ? "Perempuan" : "Laki-laki",
                    style: const TextStyle(
                        fontWeight: FontWeight.w300, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// class DataDosen extends StatelessWidget {
//   const DataDosen({
//     super.key,
//     required this.listDosen,
//   });

//   final List<DosenModel> listDosen;

//   @override
//   Widget build(BuildContext context) {
//     // Ambil lebar device
//     final width = MediaQuery.of(context).size.width;
//     // Hitung jumlah kolom sesuai lebar, misal minimal 200px per item
//     final int crossAxisCount = (width / 200).floor().clamp(1, 6);

//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: const EdgeInsets.all(0),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: crossAxisCount,
//         childAspectRatio: 0.8, // tinggi vs lebar, bisa diubah sesuai kebutuhan
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//       ),
//       itemCount: listDosen.length,
//       itemBuilder: (context, index) {
//         final dosen = listDosen[index];
//         return Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.2),
//                 spreadRadius: 2,
//                 blurRadius: 5,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const InfoRow(
//                 icon: Icons.person,
//                 text: "Nama",
//               ),
//               Text(
//                 dosen.nama,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.badge,
//                 text: "NIDN",
//               ),
//               Text(
//                 dosen.nidn,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.apartment,
//                 text: "Fakultas",
//               ),
//               Text(
//                 dosen.fakultas ?? "fakultas tidak ditemukan",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.school,
//                 text: "Prodi",
//               ),
//               Text(
//                 dosen.prodi ?? "prodi tidak ditemukan",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const InfoRow(
//                 icon: Icons.wc,
//                 text: "Jenis Kelamin",
//               ),
//               Text(
//                 dosen.jenisKelamin == "P" ? "Perempuan" : "Laki-laki",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w300,
//                   fontSize: 12,
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

class DataRumpun extends StatelessWidget {
  const DataRumpun({
    super.key,
    required this.rumpunIlmu1,
    this.rumpunIlmu2,
    this.rumpunIlmu3,
  });

  final String rumpunIlmu1;
  final String? rumpunIlmu2;
  final String? rumpunIlmu3;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InfoRow(icon: Icons.book, text: "Rumpun Ilmu 1"),
          Text(
            rumpunIlmu1,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.book_outlined, text: "Rumpun Ilmu 2"),
          Text(
            rumpunIlmu2 ?? "tidak ada informasi rumpun ilmu 2",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.menu_book, text: "Rumpun Ilmu 3"),
          Text(
            rumpunIlmu3 ?? "tidak ada informasi rumpun ilmu 3",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class DataFokusPenelitian extends StatelessWidget {
  const DataFokusPenelitian({
    super.key,
    this.bidangFokus,
    this.tema,
    this.topik,
    this.prioritasRiset,
  });

  final String? bidangFokus;
  final String? tema;
  final String? topik;
  final String? prioritasRiset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InfoRow(icon: Icons.layers, text: "Bidang Fokus"),
          Text(
            bidangFokus ?? "tidak ada informasi bidang fokus",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.topic, text: "Tema"),
          Text(
            tema ?? "tidak ada informasi tema",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.list_alt, text: "Topik"),
          Text(
            topik ?? "tidak ada informasi topik",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.star, text: "Prioritas Riset"),
          Text(
            prioritasRiset ?? "tidak ada informasi prioritas riset",
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class DataSkema extends StatelessWidget {
  const DataSkema({
    super.key,
    required this.kelompokSkema,
    required this.tkt,
    required this.kategoriTkt,
  });

  final String kelompokSkema;
  final String tkt;
  final String kategoriTkt;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InfoRow(icon: Icons.category, text: "Kelompok Skema"),
          Text(
            kelompokSkema,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.assessment, text: "TKT"),
          Text(
            tkt,
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.checklist, text: "Kategori TKT"),
          Text(
            kategoriTkt,
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class DataPenelitian extends StatelessWidget {
  const DataPenelitian({
    super.key,
    required this.judul,
    required this.tanggal,
  });

  final String judul;
  final String tanggal;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InfoRow(icon: Icons.title, text: "Judul"),
          Text(
            judul,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(height: 10),
          const InfoRow(icon: Icons.date_range, text: "Tanggal"),
          Text(
            formatTanggalFromString(tanggal),
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
