import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage10.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage12.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage4.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage3.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage2.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage1.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage5.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage6.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage7.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage8.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage11.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahFormStage9.dart';
import 'package:sipaksi/ShareKernel/Component/CirclePersonStack.dart';
import 'package:sipaksi/ShareKernel/Component/SectionWidget.dart';

class TabPengajuan extends StatelessWidget {
  TabPengajuan({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<FormSection> sections = [
      FormSection(
        title: 'Penelitian',
        isCompleted: true,
        withSub: true,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage1(),
            ),
          );
        },
        subSections: [
          FormSection(title: 'Judul'),
          FormSection(
            title: 'Tanggal Penelitian',
            content: Row(
              children: [
                Text(
                  'Tanggal Pengajuan: ',
                  style: TextStyle(color: Colors.black),
                ),
                Text(
                  '03/15/2023',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      FormSection(
        title: 'Skema Penelitian',
        isCompleted: false,
        withSub: true,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage2(),
            ),
          );
        },
        subSections: [
          FormSection(
            title: 'Kelompok Skema',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'TKT',
            content: Text(
              '3',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Kategori TKT',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
      FormSection(
        title: 'Fokus Penelitian',
        isCompleted: false,
        withSub: true,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage3(),
            ),
          );
        },
        subSections: [
          FormSection(
            title: 'Bidang Fokus',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Tema',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Topik',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Prioritas Riset',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
      FormSection(
        title: 'Rumpun Ilmu',
        isCompleted: false,
        withSub: true,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage4(),
            ),
          );
        },
        subSections: [
          FormSection(
            title: 'Rumpun Ilmu 1',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Rumpun Ilmu 2',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          FormSection(
            title: 'Rumpun Ilmu 3',
            content: Text(
              'Penelitian dasar',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
      FormSection(
        title: 'Identitas Dosen',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage5(),
            ),
          );
        },
        content: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CirclePersonStack(
              people: [],
              size: 40,
              backgroundColor: Colors.blue,
              iconColor: Colors.white,
            )
          ],
        ),
      ),
      FormSection(
        title: 'Identitas Mahasiswa',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage6(),
            ),
          );
        },
        content: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CirclePersonStack(
              people: [
                Person("Adam Furqon"),
                Person("Budi Santoso"),
                Person("Citra Lestari"),
                Person("Dewi Anggraini"),
                Person("Eko Prasetyo"),
                Person("Farhan Hidayat"),
                Person("Gita Sari"),
              ],
              size: 40,
              backgroundColor: Colors.blue,
              iconColor: Colors.white,
            )
          ],
        ),
      ),
      FormSection(
        title: 'Identitas Lainnya',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage7(),
            ),
          );
        },
        content: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CirclePersonStack(
              people: [
                Person("Adam Furqon"),
                Person("Budi Santoso"),
                Person("Citra Lestari"),
                Person("Dewi Anggraini"),
                Person("Eko Prasetyo"),
                Person("Farhan Hidayat"), // ini sudah lebih dari 5
                Person("Gita Sari"),
              ],
              size: 40,
              backgroundColor: Colors.blue,
              iconColor: Colors.white,
            )
          ],
        ),
      ),
      FormSection(
        title: 'Proposal Usulan',
        isCompleted: false,
        withSub: true,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage8(),
            ),
          );
        },
        subSections: [
          FormSection(
            title: 'Substansi Usulan',
            content: Text(
              'belum ada proposal',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
      FormSection(
        title: 'Luaran Capaian',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage9(),
            ),
          );
        },
        content: Text(
          'belum luaran',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      FormSection(
        title: 'RAB',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage10(),
            ),
          );
        },
        content: Text(
          "10 rincian biaya dengan total biaya Rp 1.000.000",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      FormSection(
        title: 'Dokumen Pendukung',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage11(),
            ),
          );
        },
        content: Text(
          'belum ada dokumen pendukung',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      FormSection(
        title: 'Dokumen Kontrak',
        isCompleted: false,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const PenelitianHibahFormStage12(),
            ),
          );
        },
        content: Text(
          'belum ada dokumen kontrak',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Status Pengajuan',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const Text(
                'Telah Didanai',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: sections.length,
              separatorBuilder: (_, __) => Divider(
                color: Colors.grey.shade300,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final s = sections[index];
                return Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: SectionWidget(section: s),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
