import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/Dashboard/Component/Search.dart';
import 'package:sipaksi/PenelitianHibah/Component/BadgeFilterWidget.dart';
import 'package:sipaksi/PenelitianHibah/Component/FilterSheetWidget.dart';
import 'package:sipaksi/PenelitianHibah/Component/PenelitianCard.dart';
import 'package:sipaksi/PenelitianHibah/Data/ActionManager.dart';
import 'package:sipaksi/PenelitianHibah/Data/DosenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriSkemaModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriTktModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/PenelitianHibahModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu1Model.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahForm.dart';
import 'package:sipaksi/ShareKernel/Component/HeadBottomSheet.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Data/FormTypeProvider.dart';
import 'package:sipaksi/ShareKernel/Data/ImageBackground.dart';
import 'package:sipaksi/ShareKernel/Data/Filter.dart';
import 'package:sipaksi/ShareKernel/Data/Images.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';
import 'package:sipaksi/ShareKernel/Data/RoleProvider.dart';

class PenelitianHibah extends StatefulWidget {
  const PenelitianHibah({super.key});

  @override
  State<PenelitianHibah> createState() => _PenelitianHibahState();
}

class _PenelitianHibahState extends State<PenelitianHibah> {
  final TextEditingController _searchController = TextEditingController();
  late ActionManager actionManager;
  final List<PenelitianHibahModel> penelitianList = [
    PenelitianHibahModel(
        assets: Images(
          source: ImageBackground().getRandomImageAsset(),
          type: "local",
        ),
        uuid: "1",
        pengaju: DosenModel(
          uuid: "100",
          nidn: "05000000",
          nama: "rex",
          jenisKelamin: "L",
        ),
        judul:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
        tanggal: "2025-02-25",
        kelompokSkema: KategoriSkemaModel(
          uuid: "1",
          label: "Penelitian Dosen Pemula (PDP)",
          min: 1,
          max: 2,
        ),
        tkt: 3,
        kategoriTkt: KategoriTktModel(
          uuid: "1",
          label: "TKT 3",
        ),
        rumpunIlmu1: RumpunIlmu1Model(
          uuid: "1",
          label: "Ilmu Komputer",
        ),
        status: PenelitianStatus.tolakPendanaan,
        dosen: [
          DosenModel(
            uuid: "1",
            nidn: "04000000",
            nama: "roger",
            jenisKelamin: "L",
          )
        ],
        proposalLink: "https://google.com"),
    PenelitianHibahModel(
        assets: Images(
          source: ImageBackground().getRandomImageAsset(),
          type: "local",
        ),
        uuid: "2",
        pengaju: DosenModel(
          uuid: "200",
          nidn: "06000000",
          nama: "rem",
          jenisKelamin: "P",
        ),
        judul:
            "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s.",
        tanggal: "2025-02-25",
        kelompokSkema: KategoriSkemaModel(
          uuid: "2",
          label: "Penelitian Dasar",
          min: 1,
          max: 2,
        ),
        tkt: 2,
        kategoriTkt: KategoriTktModel(
          uuid: "2",
          label: "TKT 2",
        ),
        rumpunIlmu1: RumpunIlmu1Model(
          uuid: "2",
          label: "Teknik Elektro",
        ),
        status: PenelitianStatus.draf,
        isMember: true,
        dosen: [
          DosenModel(
            uuid: "1",
            nidn: "04000000",
            nama: "roger",
            jenisKelamin: "L",
          )
        ],
        proposalLink: "https://google.com"),
    PenelitianHibahModel(
        assets: Images(
          source: ImageBackground().getRandomImageAsset(),
          type: "local",
        ),
        uuid: "3",
        pengaju: DosenModel(
          uuid: "300",
          nidn: "07000000",
          nama: "san",
          jenisKelamin: "P",
        ),
        judul:
            "When an unknown printer took a galley of type and scrambled it to make a type specimen book.",
        tanggal: "2025-02-25",
        kelompokSkema: KategoriSkemaModel(
          uuid: "3",
          label: "Penelitian Terapan",
          min: 1,
          max: 2,
        ),
        tkt: 5,
        kategoriTkt: KategoriTktModel(
          uuid: "3",
          label: "TKT 5",
        ),
        rumpunIlmu1: RumpunIlmu1Model(
          uuid: "3",
          label: "Kesehatan",
        ),
        status: PenelitianStatus.menungguReviewFakultas,
        isMember: true,
        dosen: [
          DosenModel(
            uuid: "1",
            nidn: "04000000",
            nama: "roger",
            jenisKelamin: "L",
          )
        ],
        proposalLink: "https://google.com"),
  ];

  Set<PenelitianStatus> _selectedStatuses = {};
  String? _selectedYear;
  SlideStatus statusTambah = SlideStatus.idle;

  List<PenelitianHibahModel> loadListData() {
    return penelitianList
        .where((data) => data.pengaju?.nidn == "100" || data.isMember)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    actionManager = ActionManager(context);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Filter> get _activeFilters {
    final List<Filter> filters = [];

    // Status
    filters.addAll(_selectedStatuses.map(
      (e) => Filter(action: "status", key: "status: ${e.label}", value: e.name),
    ));

    // Tahun
    if (_selectedYear != null && _selectedYear!.isNotEmpty) {
      filters.add(Filter(
          action: "tahun",
          key: "tahun: $_selectedYear",
          value: _selectedYear!));
    }

    // Judul (search)
    final searchText = _searchController.text.trim();
    if (searchText.isNotEmpty) {
      filters.add(Filter(
          action: "judul", key: "judul: $searchText", value: searchText));
    }

    return filters;
  }

  Future<void> _openFilterSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return FilterSheetWidget(
            selectedOptions: _selectedStatuses, initialYear: _selectedYear);
      },
    );

    if (result != null) {
      setState(() {
        _selectedStatuses = result['statuses'] as Set<PenelitianStatus>;
        final year = result['year'] as String;
        _selectedYear = year.isNotEmpty ? year : null;
      });
    }
  }

  void _showAction(BuildContext context, PenelitianHibahModel data) {
    final roleProvider = context.read<RoleProvider>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.5,
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ListView(
              children:
                  actionManager.getActionsForRole(roleProvider.access, data),
            ),
          ),
        );
      },
    );
  }

  void _showAdd(BuildContext context) {
    final TextEditingController _judulController = TextEditingController();
    DateTime today = DateTime.now();

    bool isValid() {
      return _judulController.text.isNotEmpty && today.toString().isNotEmpty;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (BuildContext context) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 0,
                  bottom: 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadBottomSheet(onClose: () {
                        Navigator.pop(context);
                      }),
                      const Label(
                        title: "Judul Penelitian",
                        requirementSize: 12,
                        requirement: true,
                      ),
                      TextFormField(
                        controller: _judulController,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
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
                      const SizedBox(height: 12),
                      const Label(
                        title: "Tanggal Pengajuan",
                        requirementSize: 12,
                        requirement: true,
                      ),
                      CalendarDatePicker(
                        initialDate: today,
                        firstDate: DateTime(today.year - 80),
                        lastDate: DateTime(today.year + 80),
                        onDateChanged: (date) {
                          setState(() {
                            today = date;
                          });
                        },
                      ),
                      SlideToUnlock(
                        status: statusTambah,
                        enabled: isValid(),
                        onUnlockRequested: () {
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
                              Navigator.pop(context);
                              Navigator.push(
                                // ignore: use_build_context_synchronously
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => PenelitianHibahForm(),
                                ),
                              );
                            });
                          });
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String generateTitle(String type, String category) =>
      "${type.toLowerCase() == 'hibah' ? 'Hibah Penelitian' : 'Hibah PKM'} ${category.toLowerCase() == 'internal' ? 'Internal' : 'Kemendikbud Ristek'}";

  @override
  Widget build(BuildContext context) {
    final formTypeProvider = context.read<FormTypeProvider>();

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
            generateTitle(formTypeProvider.type!, formTypeProvider.category!),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.tune, color: Colors.white),
              onPressed: _openFilterSheet,
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  // Search Field
                  SearchField(
                    colorCollapse: Colors.white,
                    onChanged: (value) {},
                    controller: _searchController,
                  ),
                  // TextFormField(
                  //   controller: _searchController,
                  //   keyboardType: TextInputType.text,
                  //   decoration: InputDecoration(
                  //     filled: true,
                  //     fillColor: Colors.white,
                  //     hintText: "Cari penelitian...",
                  //     hintStyle:
                  //         const TextStyle(fontSize: 14, color: Colors.grey),
                  //     contentPadding: const EdgeInsets.symmetric(
                  //       vertical: 0,
                  //       horizontal: 12,
                  //     ),
                  //     border: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(12),
                  //       borderSide:
                  //           const BorderSide(color: Colors.grey, width: 1),
                  //     ),
                  //     enabledBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(12),
                  //       borderSide:
                  //           const BorderSide(color: Colors.grey, width: 1),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(12),
                  //       borderSide:
                  //           const BorderSide(color: Colors.white, width: 2),
                  //     ),
                  //   ),
                  //   maxLines: 1,
                  // ),

                  // Container(
                  //   height: 40,
                  //   child: TextField(
                  //     controller: _searchController,
                  //     onChanged: (_) =>
                  //         setState(() {}), // refresh badge saat search berubah
                  //     decoration: InputDecoration(
                  //       hintText: "Cari penelitian...",
                  //       prefixIcon: const Icon(Icons.search),
                  //       filled: true,
                  //       fillColor: Colors.white,
                  //       contentPadding: const EdgeInsets.symmetric(
                  //           vertical: 0, horizontal: 12),
                  //       border: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //         borderSide: BorderSide.none,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: _activeFilters.map((Filter filter) {
                        return BadgeFilterWidget(
                          text: filter.key,
                          onRemove: () {
                            setState(() {
                              if (filter.action == "status") {
                                final status =
                                    PenelitianStatus.values.firstWhere(
                                  (e) => e.name == filter.value,
                                );

                                _selectedStatuses.remove(status);
                              } else if (filter.action == "tahun") {
                                _selectedYear = null;
                              } else if (filter.action == "judul") {
                                _searchController.clear();
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Container(
          color: Color(0xFFCFCFC),
          child: ListView.builder(
            itemCount: loadListData().length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final data = loadListData()[index];
              return PenelitianCard(
                data: data,
                onMorePressed: () {
                  _showAction(context, data);
                },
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
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
