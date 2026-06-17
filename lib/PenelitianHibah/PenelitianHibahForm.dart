import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sipaksi/PenelitianHibah/Component/TabAdministrasi.dart';
import 'package:sipaksi/PenelitianHibah/Component/TabHistory.dart';
import 'package:sipaksi/PenelitianHibah/Component/TabPengajuan.dart';
import 'package:sipaksi/PenelitianHibah/Component/TabSubstansi.dart';

class PenelitianHibahForm extends StatefulWidget {
  const PenelitianHibahForm({super.key});

  @override
  State<PenelitianHibahForm> createState() => _PenelitianHibahFormState();
}

class _PenelitianHibahFormState extends State<PenelitianHibahForm> {
  final String judul =
      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
      "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
      "when an unknown printer took a galley of type and scrambled it to make a type specimen book.";

  List<Widget> tabs = <Widget>[
    Tab(text: "Pengajuan"),
    Tab(text: "History"),
    Tab(text: "Administrasi"),
    Tab(text: "Substansi"),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: Colors.blue.shade300,
          centerTitle: true,
          title: const Text(
            "Penelitian Hibah",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.copy, color: Colors.white),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: judul));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Teks berhasil disalin")),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.bug_report, color: Colors.white),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Berhasil mengirim laporan")),
                );
              },
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul
            Container(
              width: double.infinity,
              color: Colors.blue.shade300,
              padding: const EdgeInsets.all(16),
              child: Text(
                judul,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 14, color: Colors.white),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),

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
                  TabPengajuan(),

                  // Tab 1: History
                  TabHistory(),

                  // Tab 2: Administrasi
                  const TabAdministrasi(),

                  // Tab 3: Substansi
                  const TabSubstansi(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
