import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/ShareKernel/Data/RoleProvider.dart';
import 'package:sipaksi/ShareKernel/Data/UserRole.dart';

class TabSubstansi extends StatefulWidget {
  const TabSubstansi({super.key});

  @override
  State<TabSubstansi> createState() => _TabSubstansiState();
}

class _TabSubstansiState extends State<TabSubstansi> {
  String? selectedTarget;

  final Map<String, Map<String, dynamic>> data = {
    'reviewer1': {
      'catatan': "",
      'status': "",
      'list': [
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
      ],
    },
    'reviewer2': {
      'catatan': "",
      'status': "",
      'list': [
        {'point': 'Kualitas Produk', 'hasil': 85, 'nilai': 1, 'bobot': 1},
        {'point': 'Kecepatan Layanan', 'hasil': 90, 'nilai': 1, 'bobot': 1},
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    selectedTarget = 'reviewer1';
  }

  @override
  Widget build(BuildContext context) {
    final roleProvider = context.read<RoleProvider>();
    final role = roleProvider.access;

    final currentData =
        data[selectedTarget]!['list'] as List<Map<String, dynamic>>;
    final currentCatatan = data[selectedTarget]!['catatan'] as String;
    final currentStatus = data[selectedTarget]!['status'] as String;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (role == UserRole.dosenMember ||
                role == UserRole.dosenOwn ||
                role == UserRole.fakultas ||
                role == UserRole.admin) ...[
              if (role == UserRole.admin) ...[
                Row(
                  children: [
                    const Text(
                      "Penilaian",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButton<String>(
                        value: selectedTarget,
                        isExpanded: true,
                        items: data.keys
                            .map((key) => DropdownMenuItem(
                                  value: key,
                                  child: Text(
                                    key.toUpperCase(),
                                    style: TextStyle(
                                      color: Colors.blue.shade800,
                                      fontWeight: FontWeight.w300,
                                      fontSize: 12,
                                    ),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedTarget = value;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
              LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints:
                          BoxConstraints(minWidth: constraints.maxWidth),
                      child: DataTable(
                        columnSpacing: 20,
                        columns: const [
                          DataColumn(label: Text('No')),
                          DataColumn(label: Text('Point')),
                          DataColumn(label: Text('Hasil')),
                          DataColumn(label: Text('Nilai')),
                          DataColumn(label: Text('Bobot')),
                          DataColumn(label: Text('Total')),
                        ],
                        rows: [
                          ...List.generate(
                            currentData.length,
                            (index) => DataRow(
                              cells: [
                                DataCell(
                                  Text((index + 1).toString()),
                                ),
                                DataCell(
                                  Text(currentData[index]['point']),
                                ),
                                DataCell(
                                  Text(currentData[index]['hasil'].toString()),
                                ),
                                DataCell(
                                  Text(currentData[index]['nilai'].toString()),
                                ),
                                DataCell(
                                  Text(currentData[index]['bobot'].toString()),
                                ),
                                DataCell(
                                  Text((currentData[index]['nilai'] *
                                          currentData[index]['bobot'])
                                      .toString()),
                                ),
                              ],
                            ),
                          ),
                          DataRow(
                            cells: [
                              DataCell(SizedBox()),
                              DataCell(SizedBox()),
                              DataCell(SizedBox()),
                              DataCell(SizedBox()),
                              DataCell(
                                Text(
                                  'Total',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  currentData.fold<double>(0,
                                      (previousValue, element) {
                                    return previousValue +
                                        (element['nilai'] * element['bobot']);
                                  }).toStringAsFixed(2),
                                ),
                              ),
                            ],
                          ),
                          if (data.entries.length > 1)
                            DataRow(
                              cells: [
                                DataCell(SizedBox()),
                                DataCell(SizedBox()),
                                DataCell(SizedBox()),
                                DataCell(SizedBox()),
                                DataCell(
                                  Text(
                                    'Rata-rata',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    (data.entries.map((entry) {
                                              final list =
                                                  entry.value['list'] as List;
                                              return list.fold<double>(
                                                0,
                                                (prev, el) =>
                                                    prev +
                                                    (el['nilai'] * el['bobot']),
                                              );
                                            }).fold<double>(0,
                                                (sum, total) => sum + total) /
                                            data.length)
                                        .toStringAsFixed(2),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              const Text(
                "Status",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                currentStatus.isEmpty ? "belum dinilai" : currentStatus,
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Catatan",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                currentCatatan.isEmpty ? "tidak ada catatan" : currentCatatan,
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                ),
              ),
            ] else ...[
              const Center(
                child: Text("Fitur ini tidak tersedia untuk level anda"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
