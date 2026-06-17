import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/ShareKernel/Data/RoleProvider.dart';
import 'package:sipaksi/ShareKernel/Data/UserRole.dart';

class TabAdministrasi extends StatefulWidget {
  const TabAdministrasi({super.key});

  @override
  State<TabAdministrasi> createState() => _TabAdministrasiState();
}

class _TabAdministrasiState extends State<TabAdministrasi> {
  String? selectedTarget;

  final Map<String, Map<String, dynamic>> data = {
    'fakultas': {
      'catatan': "",
      'status': "",
      'list': [
        {'point': 'Kualitas Produk', 'keterangan': 'hello'},
        {'point': 'Kecepatan Layanan', 'keterangan': 'hello'},
      ],
    },
    'lppm': {
      'catatan': "Perlu evaluasi",
      'status': "perbaikan",
      'list': [
        {'point': 'Harga', 'keterangan': 'hello'},
        {'point': 'Pelayanan Customer', 'keterangan': 'hello'},
      ],
    },
  };

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final roleProvider = context.read<RoleProvider>();
    final role = roleProvider.access;
    selectedTarget ??= (role == UserRole.admin) ? 'lppm' : 'fakultas';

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
                          DataColumn(label: Text('Keterangan')),
                        ],
                        rows: List.generate(
                          currentData.length,
                          (index) => DataRow(
                            cells: [
                              DataCell(Text((index + 1).toString())),
                              DataCell(Text(currentData[index]['point'])),
                              DataCell(Text(currentData[index]['keterangan'])),
                            ],
                          ),
                        ),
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
