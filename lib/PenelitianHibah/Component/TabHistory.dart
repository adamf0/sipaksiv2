import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Data/HistoryItem.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';
import 'package:sipaksi/ShareKernel/Formatter/DateFormatter.dart';

class TabHistory extends StatelessWidget {
  TabHistory({super.key});

  // Contoh data history
  final List<HistoryItem> historyData = [
    HistoryItem(
      waktu: DateTime.parse('2025-09-02 10:00:00'),
      title: 'Pembuatan Proposal',
      description:
          'proposal deangan judul lorem pada tanggal penelitian xxxx-xx-xx berhasil dibuat',
      status: PenelitianStatus.draf,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-03 12:30:00'),
      title: 'Update Proposal',
      description: 'perbaikan data step 2',
      status: PenelitianStatus.draf,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Review Member',
      description:
          'perbaikan sudah diperbaharui dan meminta anggota untuk approve penelitian',
      status: PenelitianStatus.menungguAnggota,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Review Fakultas',
      description:
          'proposal penelitian sedang di review administrasi oleh fakultas masing-masing',
      status: PenelitianStatus.menungguReviewFakultas,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Review Fakultas',
      description: 'proposal penelitian sudah dinilai',
      status: PenelitianStatus.menungguReviewFakultas,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Review LPPM',
      description: 'proposal penelitian sedang di review LPPM',
      status: PenelitianStatus.menungguReviewLppm,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Review LPPM',
      description: 'proposal penelitian sudah dinilai',
      status: PenelitianStatus.menungguReviewLppm,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Penugasan Reviewer',
      description:
          'proposal penelitian sedang dipilih reviewer yang akan meninilai',
      status: PenelitianStatus.menungguPilihReviewer,
    ),
    HistoryItem(
      waktu: DateTime.parse('2025-09-04 15:45:00'),
      title: 'Selesai Review',
      description:
          'proposal penelitian sudah di review, sekaraneng menunggu keputusan LPPM',
      status: PenelitianStatus.terima,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: historyData.length,
      itemBuilder: (context, index) {
        final item = historyData[index];
        return HistoryCard(
          isLast: index == historyData.length - 1,
          title: item.title,
          subtitle: item.description,
          status: item.status,
          infoDate: item.waktu,
        );
      },
    );
  }
}

class HistoryCard extends StatelessWidget {
  final bool isLast;
  final String title;
  final String subtitle;
  final PenelitianStatus status;
  final DateTime? infoDate;

  const HistoryCard({
    super.key,
    required this.isLast,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.infoDate,
  });

  @override
  Widget build(BuildContext context) {
    Color accentGreen = const Color(0xFF1FB16A);
    Color softGreen = const Color(0xFFE8F8EE);

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: isLast ? Border.all(color: accentGreen, width: 1.5) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Leading icon
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: softGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(
                Icons.local_fire_department,
                color: Color(0xFF1FB16A),
                size: 26,
              ),
            ),
          ),

          const SizedBox(width: 14),

          // Title & subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B6F75),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 10),

                // Status + tanggal
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  alignment: WrapAlignment.start, // center horizontal
                  crossAxisAlignment:
                      WrapCrossAlignment.center, // center vertical
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: status.colorBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status.label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: status.colorText,
                        ),
                      ),
                    ),
                    if (infoDate != null)
                      Text(
                        formatTanggal(infoDate),
                        style: TextStyle(
                          fontSize: 13,
                          color: accentGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Trailing check
          if (isLast)
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: accentGreen,
                  width: 1.6,
                ),
                color: Colors.white,
              ),
              child: Center(
                child: Icon(
                  Icons.check,
                  color: accentGreen,
                  size: 20,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
