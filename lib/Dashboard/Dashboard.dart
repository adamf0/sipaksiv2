import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/Dashboard/Component/Kategori.dart';
import 'package:sipaksi/Dashboard/Component/MenuItem.dart';
import 'package:sipaksi/Dashboard/Component/Search.dart';
import 'package:sipaksi/Dashboard/Component/StatCard.dart';
import 'package:sipaksi/Insentif/Data/IndexPublikasiModel.dart';
import 'package:sipaksi/MasterData/Data/AkurasiPenelitianModel.dart';
import 'package:sipaksi/MasterData/Data/ArtikelMediaMassaModel.dart';
import 'package:sipaksi/MasterData/Data/FormInput.dart';
import 'package:sipaksi/MasterData/Data/InovasiPemesahanMasalahModel.dart';
import 'package:sipaksi/MasterData/Data/JumlahKolaboratorPublikasiBereputasiModel.dart';
import 'package:sipaksi/MasterData/Data/KebaharuanReferensiModel.dart';
import 'package:sipaksi/MasterData/Data/KejelasanPembagianTugasTimModel.dart';
import 'package:sipaksi/MasterData/Data/KelompokMitraModel.dart';
import 'package:sipaksi/MasterData/Data/KesesuaianIpteksModel.dart';
import 'package:sipaksi/MasterData/Data/KesesuaianJadwalModel.dart';
import 'package:sipaksi/MasterData/Data/KesesuaianPenugasanModel.dart';
import 'package:sipaksi/MasterData/Data/KesesuaianSolusiMasalahMitraModel.dart';
import 'package:sipaksi/MasterData/Data/KesesuaianWaktuRabLuaranFasilitasModel.dart';
import 'package:sipaksi/MasterData/Data/KeseuaianTktModel.dart';
import 'package:sipaksi/MasterData/Data/KetajamanAnalisisModel.dart';
import 'package:sipaksi/MasterData/Data/KetajamanPerumusanMasalahModel.dart';
import 'package:sipaksi/MasterData/Data/KewajaranTahapanTargetModel.dart';
import 'package:sipaksi/MasterData/Data/KredibilitasMitraDukunganModel.dart';
import 'package:sipaksi/MasterData/Data/LuaranArtikelModel.dart';
import 'package:sipaksi/MasterData/Data/MetodeRencanaKegiatanModel.dart';
import 'package:sipaksi/MasterData/Data/ModelFeasibilityStudyModel.dart';
import 'package:sipaksi/MasterData/Data/PeningkatanKeberdayaanMitraModel.dart';
import 'package:sipaksi/MasterData/Data/PotensiKetercapaianLuaranDijanjikanModel.dart';
import 'package:sipaksi/MasterData/Data/PublikasiDisitasiProposalModel.dart';
import 'package:sipaksi/MasterData/Data/RelevansiKepakaranTemaProposalModel.dart';
import 'package:sipaksi/MasterData/Data/RelevansiKualitasReferensiModel.dart';
import 'package:sipaksi/MasterData/Data/RelevansiProdukKepentinganNasionalModel.dart';
import 'package:sipaksi/MasterData/Data/RoadmapPenelitianModel.dart';
import 'package:sipaksi/MasterData/Data/RumusanPrioritasMitraModel.dart';
import 'package:sipaksi/MasterData/Data/SotaKebaharuanModel.dart';
import 'package:sipaksi/MasterData/Data/VideoKegiatanModel.dart';
import 'package:sipaksi/MasterData/KategoriSumberDana.dart';
import 'package:sipaksi/MasterData/Luaran.dart';
import 'package:sipaksi/MasterData/SimpleCrudV1.dart';
import 'package:sipaksi/PKM/Data/FokusPengabdianModel.dart';
import 'package:sipaksi/PKM/Data/IndikatorCapaianModel.dart';
import 'package:sipaksi/PKM/Data/JenisLuaranModel.dart';
import 'package:sipaksi/PKM/Data/RIRNModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/BidangFokusModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriLuaranModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KategoriTktModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KelompokRabModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/KomponenModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/PrioritasModel.dart';
import 'package:sipaksi/PenelitianHibah/Data/RumpunIlmu1Model.dart';
import 'package:sipaksi/PenelitianHibah/Data/SatuanModel.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibah.dart';
import 'package:sipaksi/Report/Leaderboard.dart';
import 'package:sipaksi/ShareKernel/Data/FormTypeProvider.dart';
import 'package:sipaksi/ShareKernel/Data/Images.dart';
import 'package:sipaksi/ShareKernel/Data/RoleProvider.dart';
import 'package:sipaksi/ShareKernel/Data/UserRole.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with TickerProviderStateMixin {
  late ScrollController _scrollController;

  late AnimationController _rotationSintaController;
  late Animation<double> _rotationAnimation;
  late AnimationController _bounceSintaController;
  late Animation<double> _bounce2Animation;

  late AnimationController _bounceJafungController;
  late Animation<double> _bounceAnimation;

  bool lastStatus = true;
  double height = 200;
  String jafung = "Lektor";
  String idSinta = "";

  void _scrollListener() {
    if (_isShrink != lastStatus) {
      setState(() {
        lastStatus = _isShrink;
      });
    }
  }

  bool get _isShrink {
    return _scrollController.hasClients &&
        _scrollController.offset > (height - kToolbarHeight);
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_scrollListener);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final roleProvider = context.read<RoleProvider>();
      roleProvider.setRole(UserRole.admin);
    });

    _rotationSintaController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _bounceJafungController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _bounceSintaController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    _rotationAnimation = Tween<double>(begin: 0, end: -2 * 3.14159).animate(
      CurvedAnimation(parent: _rotationSintaController, curve: Curves.linear),
    );
    _bounceAnimation = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(
        parent: _bounceJafungController,
        curve: Curves.bounceInOut,
      ),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _bounceJafungController.reverse();
        }
      });
    _bounce2Animation = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(
        parent: _bounceSintaController,
        curve: Curves.bounceInOut,
      ),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _bounceSintaController.reverse();
        }
      });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void showInfoJafung(BuildContext context, String deskripsi) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informasi',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                deskripsi,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openServices(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // biar bisa tinggi 90%
      isDismissible: false, // ga bisa tap luar
      enableDrag: false, // ga bisa drag
      backgroundColor: Colors.white,
      builder: (ctx) {
        final height = MediaQuery.of(ctx).size.height * 0.9; // 90% tinggi layar
        return SizedBox(
          height: height,
          child: const ServicesScreen(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final formTypeProvider = Provider.of<FormTypeProvider>(context);

    return Scaffold(
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              backgroundColor: !_isShrink
                  ? Colors.white
                  : Theme.of(context).colorScheme.secondary,
              expandedHeight: height,
              floating: false,
              pinned: true,
              actions: !_isShrink
                  ? [
                      IconButton(
                        icon: Icon(
                          Icons.notifications_none,
                          size: 26,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          print("Edit ditekan");
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.account_circle_outlined,
                          size: 26,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          print("Edit ditekan");
                        },
                      ),
                      SizedBox(width: 12),
                    ]
                  : null,
              flexibleSpace: LayoutBuilder(
                builder: (context, constraints) {
                  final double maxHeight = constraints.maxHeight;
                  final double t =
                      (maxHeight - kToolbarHeight) / (height - kToolbarHeight);
                  // t = 1.0 saat expanded penuh
                  // t = 0.0 saat collapsed penuh

                  return FlexibleSpaceBar(
                    collapseMode: CollapseMode.pin,
                    centerTitle: false,
                    titlePadding: const EdgeInsetsDirectional.only(
                      start: 16,
                      end: 16,
                      bottom: 12,
                    ),
                    title: _isShrink
                        ? Row(
                            children: [
                              Expanded(
                                child: SearchField(
                                  colorCollapse: Colors.white,
                                  onChanged: (value) {},
                                ),
                              ),
                              const SizedBox(width: 12),
                              InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(12),
                                child: const Icon(
                                  Icons.notifications_none,
                                  size: 22,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(12),
                                child: const Icon(
                                  Icons.account_circle_outlined,
                                  size: 22,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          )
                        : null,
                    background: Padding(
                      padding: EdgeInsets.fromLTRB(
                        16,
                        MediaQuery.of(context).padding.top + 16,
                        16,
                        16,
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Opacity(
                          opacity: t.clamp(
                            0.0,
                            1.0,
                          ),
                          child: Transform.translate(
                            offset: Offset(
                              0,
                              20 * (1 - t),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Hai",
                                  style: TextStyle(fontSize: 18),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  "Adam Furqon",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                SearchField(
                                  onChanged: (value) {},
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ];
        },
        body: Container(
          color: Color(0xFFFCFCFC),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(children: [
              // Stat Card
              // SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent:
                        MediaQuery.of(context).size.width / 3, // 3 item per row
                    childAspectRatio: 1, // Menjaga aspek rasio agar tetap kotak
                    crossAxisSpacing: 6,
                    mainAxisSpacing: 6,
                  ),
                  children: [
                    StatCard.fromText(
                      icon: Icons.star,
                      text: idSinta.isEmpty ? "-" : "1200",
                      label: 'Score Sinta',
                      bgColor: idSinta.isEmpty
                          ? const Color.fromARGB(240, 179, 11, 11)
                          : const Color.fromARGB(242, 226, 183, 26),
                      iconColor: idSinta.isEmpty
                          ? const Color.fromARGB(240, 179, 11, 11)
                          : const Color.fromARGB(242, 226, 183, 26),
                      extraAction: idSinta.isNotEmpty
                          ? AnimatedBuilder(
                              animation: _rotationAnimation,
                              builder: (context, child) {
                                return Transform.rotate(
                                  angle: _rotationAnimation.value,
                                  child: IconButton(
                                    onPressed: () {
                                      _rotationSintaController.forward(from: 0);
                                    },
                                    icon: Icon(
                                      Icons.replay_outlined,
                                      color: Colors.white,
                                    ),
                                  ),
                                );
                              },
                            )
                          : AnimatedBuilder(
                              animation: _bounce2Animation,
                              builder: (context, child) {
                                return Transform.rotate(
                                  angle: _bounce2Animation.value,
                                  child: IconButton(
                                    onPressed: () {
                                      _bounceSintaController.forward(from: 0);
                                      showInfoJafung(
                                        context,
                                        "Author Id Sinta anda adalah ${idSinta.isEmpty ? "-" : idSinta}, Jika data tidak benar silahkan akses fitur Profile > Update Sinta dan perbaharui Author Id Sinta",
                                      );
                                    },
                                    icon: Icon(
                                      Icons.info_outline,
                                      color: Colors.white,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    StatCard.fromText(
                      icon: Icons.emoji_events,
                      text: jafung,
                      label: 'Jafung',
                      bgColor: const Color.fromARGB(241, 86, 26, 226),
                      iconColor: const Color.fromARGB(241, 86, 26, 226),
                      extraAction: AnimatedBuilder(
                        animation: _bounceAnimation,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _bounceAnimation.value,
                            child: IconButton(
                              onPressed: () {
                                _bounceJafungController.forward(from: 0);
                                showInfoJafung(
                                  context,
                                  "Jabatan fungsional anda adalah $jafung. Data ini ini bersal dari aplikasi simpeg (old) yang dikelola oleh BAUM, jika datanya tidak sesuai dengan kondisi saat ini silahkan ke BAUM untuk memperbaiki datanya.",
                                );
                              },
                              icon: Icon(
                                Icons.info_outline,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    StatCard.fromAmount(
                      icon: Icons.attach_money,
                      amount: 5000000, // 5 juta
                      label: "Uang",
                      bgColor: const Color.fromARGB(210, 18, 185, 29),
                      iconColor: const Color.fromARGB(210, 18, 185, 29),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 150, // maksimal lebar item
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  children: [
                    MenuItem(
                      icon: Icons.attach_money,
                      label: "Insentif",
                      onTap: () {},
                    ),
                    MenuItem(
                      icon: Icons.article_outlined,
                      label: "Hibah Penelitian Internal",
                      onTap: () {
                        formTypeProvider.setType("hibah");
                        formTypeProvider.setCategory("internal");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const PenelitianHibah(),
                          ),
                        );
                      },
                    ),
                    MenuItem(
                      icon: Icons.public,
                      label: "Hibah Penelitian Kemendikbud Ristek",
                      onTap: () {
                        formTypeProvider.setType("hibah");
                        formTypeProvider.setCategory("nasional");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const PenelitianHibah(),
                          ),
                        );
                      },
                    ),
                    MenuItem(
                      icon: Icons.send,
                      label: "Hibah PKM Internal",
                      onTap: () {
                        formTypeProvider.setType("pkm");
                        formTypeProvider.setCategory("internal");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const PenelitianHibah(),
                          ),
                        );
                      },
                    ),
                    MenuItem(
                      icon: Icons.flight_takeoff,
                      label: "Hibah PKM Kemendikbud Ristek",
                      onTap: () {
                        formTypeProvider.setType("pkm");
                        formTypeProvider.setCategory("nasional");
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const PenelitianHibah(),
                          ),
                        );
                      },
                    ),
                    // MenuItem(
                    //   icon: Icons.flight_takeoff,
                    //   label: "Penelitian & Pengabdian Masyarakat Lainnya / Internasional",
                    //   onTap: () {},
                    // ),
                    MenuItem(
                      icon: Icons.more_horiz,
                      label: "Lainnya",
                      onTap: () {
                        _openServices(context);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              KategoriWidget(
                title: "Kategori Penelitian Hibah",
                items: [
                  KategoriCardItem(
                    title: "Penelitian Dosen Pemula (PDP)",
                    role: "Lektor",
                    min: 0,
                    max: 152,
                    assets: Images(source: "assets/mtk.png", type: "local"),
                  ),
                  KategoriCardItem(
                    title: "Penelitian Dasar",
                    role: "Lektor",
                    min: 100,
                    assets: Images(source: "assets/mtk.png", type: "local"),
                  ),
                  KategoriCardItem(
                    title: "Penelitian Terapan",
                    role: "Lektor",
                    min: 100,
                    assets: Images(source: "assets/mtk.png", type: "local"),
                  ),
                  KategoriCardItem(
                    title: "Penelitian Kolaborasi",
                    role: "Lektor",
                    min: 100,
                    assets: Images(source: "assets/mtk.png", type: "local"),
                  ),
                ],
              ),
              SizedBox(height: 8),

              KategoriWidget(
                title: "Kategori Pengabdian",
                items: [
                  KategoriCardItem(
                    title: "Pengabdian Masyarakat",
                    role: "Lektor",
                    min: 0,
                    max: 152,
                    assets: Images(source: "assets/kimia.jpg", type: "local"),
                  ),
                  KategoriCardItem(
                    title: "Pengabidan Masyarakat Kolaborasi",
                    role: "Lektor",
                    min: 100,
                    assets: Images(source: "assets/kimia.jpg", type: "local"),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ]),
          ),
        ),
      ),
    );
  }
}

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String query = '';
  final GlobalKey _rowKey = GlobalKey();
  double? _rowHeight;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _rowKey.currentContext;
      if (context != null) {
        final box = context.findRenderObject() as RenderBox;
        setState(() {
          _rowHeight = box.size.height;
        });
      }
    });

    super.initState();
  }

  // 🔎 fungsi filter
  bool _matchesQuery(_ListService service, String query) {
    if (query.isEmpty) return true;
    final q = query.toLowerCase();
    return service.title.toLowerCase().contains(q) ||
        service.subtitle.toLowerCase().contains(q) ||
        service.tags.any((tag) => tag.toLowerCase().contains(q));
  }

  @override
  Widget build(BuildContext context) {
    List<FeatureSection> featureSections = [
      FeatureSection(
        title: 'Pengajuan Insentif & Hibah',
        subtitle:
            'Pengajuan Insentif, Hibah & Pengabdian Masyarakat Jauh Lebih Mudah',
        services: [
          _ListService(
            title: 'Insentif Publikasi',
            subtitle:
                'Dukungan untuk dosen yang publikasi di jurnal bereputasi',
            onClick: () {},
            tags: [],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Hibah Penelitian Internal',
            subtitle:
                'Pendanaan riset untuk meningkatkan kualitas penelitian kampus',
            onClick: () {},
            tags: [],
            icon: Icons.science,
          ),
          _ListService(
            title: 'Hibah Penelitian Kemendikbud Ristek',
            subtitle: 'Program nasional untuk mendukung penelitian dosen',
            onClick: () {},
            tags: [],
            icon: Icons.account_balance,
          ),
          _ListService(
            title: 'Hibah PKM Internal',
            subtitle:
                'Pendanaan kegiatan pengabdian masyarakat tingkat universitas',
            onClick: () {},
            tags: [],
            icon: Icons.groups,
          ),
          _ListService(
            title: 'Hibah PKM Kemendikbud Ristek',
            subtitle: 'Program nasional untuk kegiatan PKM dosen',
            onClick: () {},
            tags: [],
            icon: Icons.public,
          ),
        ],
      ),
      FeatureSection(
        title: 'Lainnya',
        subtitle:
            'Fitur tambahan untuk mendukung pengelolaan penelitian dan PKM',
        services: [
          _ListService(
            title: 'Export Terima Pendanaan',
            subtitle:
                'Unduh daftar penerima pendanaan dalam format Excel atau PDF.',
            onClick: () {},
            tags: [],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Export Penelitian',
            subtitle:
                'Ekspor data seluruh penelitian yang telah diajukan atau berjalan.',
            onClick: () {},
            tags: [],
            icon: Icons.science,
          ),
          _ListService(
            title: 'Export Penilaian Reviewer',
            subtitle:
                'Ekspor hasil penilaian reviewer untuk kebutuhan rekapitulasi.',
            onClick: () {},
            tags: [],
            icon: Icons.account_balance,
          ),
          _ListService(
            title: 'Laporan',
            subtitle:
                'Akses laporan penelitian dan PKM dalam format ringkas dan detail.',
            onClick: () {},
            tags: [],
            icon: Icons.groups,
          ),
          _ListService(
            title: 'Leader Board Insentif',
            subtitle: 'Peringkat berdasarkan capaian insentif dosen',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Leaderboard()),
              );
            },
            tags: [],
            icon: Icons.groups,
          ),
        ],
      ),
      FeatureSection(
        title: 'Master Data',
        subtitle: 'Kontrol sumber data penelitian & pengabdian masyarakat',
        services: [
          _ListService(
            title: 'Penugasan Reviewer',
            subtitle:
                'Atur dosen sebagai reviewer untuk menilai substansi penelitian & pengabdian masyarakat',
            onClick: () {},
            tags: [],
            icon: Icons.assignment_ind,
          ),
          _ListService(
            title: 'Kelompok RAB',
            subtitle: 'Kategori anggaran penelitian & pengabdian masyarakat',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kelompok RAB',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: belanja bahan",
                        required: true,
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KelompokRabModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rab",
            ],
            icon: Icons.attach_money,
          ),
          _ListService(
            title: 'Kategori Luaran',
            subtitle: 'Jenis laporan penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kategori Luaran',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: luaran lainnya",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KategoriLuaranModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Luaran",
            ],
            icon: Icons.description,
          ),
          _ListService(
            title: 'Luaran',
            subtitle: 'Hasil luaran penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => Luaran(
                    title: 'Luaran',
                    targetUrl: "https://google.com",
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Luaran",
            ],
            icon: Icons.outbox,
          ),
          _ListService(
            title: 'Kelompok Mitra',
            subtitle: 'Kelompok mitra kerjasama penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kelompok Mitra',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: produktif",
                        required: true,
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KelompokMitraModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Dokumen Mitra",
            ],
            icon: Icons.handshake,
          ),
          _ListService(
            title: 'Komponen',
            subtitle: 'Komponen kegiatan riset & pengabdian masyarakat',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Komponen',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: atk",
                        required: true,
                      ),
                      FormInput(
                        keyState: "maksimum pagu anggaran",
                        title: "Maksimum Pagu Anggaran",
                        accessor: "maxPagu",
                        placeholder: "misal: 10.000.000",
                        type: "rupiah",
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KomponenModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rab",
            ],
            icon: Icons.widgets,
          ),
          _ListService(
            title: 'Satuan',
            subtitle: 'Satuan ukuran dalam RAB',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Satuan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: OJ (Orang/jam)",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: SatuanModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rab",
            ],
            icon: Icons.straighten,
          ),
          _ListService(
            title: 'Kategori Mitra', //PR: masih dipertanyakan
            subtitle: 'Jenis mitra penelitian & pengabdian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kategori Mitra',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: institusi pemerintah dalam negeri",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KelompokMitraModel.empty(),
                  ),
                ),
              );
            },
            tags: [],
            icon: Icons.people_alt,
          ),
          _ListService(
            title: 'Kategori Sumber Dana',
            subtitle: 'Jenis sumber pendanaan penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => KategoriSumberDana(
                    title: 'Kategori Sumber Dana',
                    targetUrl: "https://google.com",
                  ),
                ),
              );
            },
            tags: [],
            icon: Icons.savings,
          ),
          _ListService(
            title: 'Rumpun Ilmu 1',
            subtitle: 'Klasifikasi bidang ilmu level 1',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Rumpun Ilmu 1',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: farmasi",
                        required: true,
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RumpunIlmu1Model.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rumpun Ilmu",
            ],
            icon: Icons.category,
          ),
          _ListService(
            title: 'Rumpun Ilmu 2',
            subtitle: 'Klasifikasi bidang ilmu level 2',
            onClick: () {},
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rumpun Ilmu",
            ],
            icon: Icons.layers,
          ),
          _ListService(
            title: 'Rumpun Ilmu 3',
            subtitle: 'Klasifikasi bidang ilmu level 3',
            onClick: () {},
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Rumpun Ilmu",
            ],
            icon: Icons.account_tree,
          ),
          _ListService(
            title: 'Bidang Fokus Penelitian',
            subtitle: 'Bidang prioritas riset universitas',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Bidang Fokus Penelitian',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: lainnya",
                        required: true,
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: BidangFokusModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.center_focus_strong,
          ),
          _ListService(
            title: 'Index Publikasi',
            subtitle: 'Daftar index jurnal ilmiah',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Index Publikasi',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Scopus Q1",
                        required: true,
                      ),
                      FormInput(
                        keyState: "sbu",
                        title: "SBU",
                        accessor: "sbu",
                        placeholder: "misal: 10.000.000",
                        type: "rupiah",
                        required: true,
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: IndexPublikasiModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Input Insentif"],
            icon: Icons.book,
          ),
          _ListService(
            title: 'Indikator Capaian',
            subtitle: 'Target & indikator capaian penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Indikator Capaian',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Internasional",
                        required: true,
                      ),
                      FormInput(
                        keyState: "status",
                        title: "Status",
                        accessor: "status",
                        placeholder: "misal: Tercapai",
                      )
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: IndikatorCapaianModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Luaran",
            ],
            icon: Icons.assessment,
          ),
          _ListService(
            title: 'Jenis Luaran',
            subtitle: 'Jenis luaran riset & pengabdian masyarakat',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Jenis Luaran',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Video Kegiatan",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: JenisLuaranModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Luaran",
            ],
            icon: Icons.assignment,
          ),
          _ListService(
            title: 'Kategori Skema',
            subtitle: 'Kategori skema hibah penelitian',
            onClick: () {},
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Skema Penelitian",
            ],
            icon: Icons.category_outlined,
          ),
          _ListService(
            title: 'Kategori TKT',
            subtitle: 'Level kesiapan teknologi penelitian',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kategori TKT',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Software",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KategoriTktModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Skema Penelitian",
            ],
            icon: Icons.auto_graph,
          ),
          _ListService(
            title: 'Prioritas Riset',
            subtitle: 'Prioritas penelitian universitas',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kategori TKT',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Ekonomi Hijau",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: PrioritasModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.star,
          ),
          _ListService(
            title: 'Tema Riset',
            subtitle: 'Tema utama penelitian dosen',
            onClick: () {},
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.topic,
          ),
          _ListService(
            title: 'Topik Riset',
            subtitle: 'Topik spesifik penelitian',
            onClick: () {},
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.lightbulb,
          ),
          _ListService(
            title: 'Fokus Pengabdian',
            subtitle: 'Fokus kegiatan pengabdian masyarakat',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kategori TKT',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Ekonomi Hijau",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: FokusPengabdianModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.volunteer_activism,
          ),
          _ListService(
            title: 'Kategori Program Pengabdian',
            subtitle: 'Kategori program pengabdian masyarakat',
            onClick: () {},
            tags: [
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.workspaces,
          ),
          _ListService(
            title: 'Rencana Induk Riset Nasional',
            subtitle: 'RIRN sebagai acuan penelitian nasional',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'RIRN',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Pendidikan Bermutu",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RIRNModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah PKM Internal",
              "Hibah PKM Kemendikbut Ristek",
              "Input Fokus Penelitian",
            ],
            icon: Icons.flag,
          ),
          _ListService(
            title: 'Pengguna',
            subtitle: 'Data pengguna yang bisa akses sistem selain dosen',
            onClick: () {},
            tags: [],
            icon: Icons.manage_accounts,
          ),
        ],
      ),
      FeatureSection(
        title: 'Pembobotan',
        subtitle: 'Pengaturan bobot penelitian dan pengabdian masyarakat',
        services: [
          _ListService(
            title: 'Seleksi Proposal Penelitian',
            subtitle: 'Pengaturan bobot penilaian hibah',
            onClick: () {},
            tags: [],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Seleksi Proposal PKM',
            subtitle: 'Pengaturan bobot penilaian pengabdian masyarakat',
            onClick: () {},
            tags: [],
            icon: Icons.science,
          ),
        ],
      ),
      FeatureSection(
        title: 'Komponen Substansi',
        subtitle: 'Pengaturan opsi pilihan pada form reviewer',
        services: [
          // --- Hibah ---
          _ListService(
            title:
                'Publikasi, kekayaan intelektual, buku ketua pengusul yang disitasi pada proposal',
            subtitle:
                'Menilai rekam jejak publikasi, kekayaan intelektual, atau buku ketua pengusul yang relevan dengan proposal.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Publikasi, kekayaan intelektual, buku ketua pengusul yang disitasi pada proposal',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: lebih dari 4",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: PublikasiDisitasiProposalModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title:
                'Relevansi kepakaran pengusul dengan tema proposal (kata kunci)',
            subtitle:
                'Kesesuaian bidang kepakaran pengusul dengan tema penelitian yang diajukan.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Relevansi kepakaran pengusul dengan tema proposal (kata kunci)',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Pendidikan Bermutu",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RelevansiKepakaranTemaProposalModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Jumlah kolaborator publikasi internasional bereputasi',
            subtitle:
                'Jumlah mitra kolaborasi dalam publikasi internasional yang berkualitas.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Jumlah kolaborator publikasi internasional bereputasi',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Pendidikan Bermutu",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass:
                        JumlahKolaboratorPublikasiBereputasiModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title:
                'Relevansi produk yang akan dikembangkan terhadap kepentingan nasional',
            subtitle:
                'Kesesuaian rencana produk dengan kebutuhan dan prioritas pembangunan nasional.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Relevansi produk yang akan dikembangkan terhadap kepentingan nasional',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Pendidikan Bermutu",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass:
                        RelevansiProdukKepentinganNasionalModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Ketajaman perumusan masalah',
            subtitle:
                'Kejelasan dan kedalaman analisis dalam merumuskan masalah penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Ketajaman perumusan masalah',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Pendidikan Bermutu",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KetajamanPerumusanMasalahModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Inovasi pendekatan pemecahan masalah',
            subtitle:
                'Kreativitas dan kebaruan pendekatan yang ditawarkan untuk memecahkan masalah penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Inovasi pendekatan pemecahan masalah',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Inovatif",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: InovasiPemesahanMasalahModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'State of the art (SOTA) dan kebaruan',
            subtitle:
                'Tingkat kebaruan ide dibandingkan penelitian sebelumnya.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'State of the art (SOTA) dan kebaruan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Banyak peneliti serupa",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: SotaKebaharuanModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Akurasi peta jalan (roadmap) penelitian',
            subtitle:
                'Keterpaduan dan kejelasan roadmap penelitian yang direncanakan.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Akurasi peta jalan (roadmap) penelitian',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Metode tidak akurat",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RoadmapPenelitianModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Akurasi metode penelitian',
            subtitle:
                'Kesesuaian dan ketepatan metode penelitian dengan tujuan penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Akurasi metode penelitian',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Metode tidak akurat",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: AkurasiPenelitianModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kejelasan pembagian tugas tim peneliti',
            subtitle:
                'Kesesuaian peran anggota tim dalam mendukung pelaksanaan penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kejelasan pembagian tugas tim peneliti',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Tidak ada pembagian tim",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KejelasanPembagianTugasTimModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kesesuaian metode dengan waktu, RAB, luaran dan fasilitas',
            subtitle:
                'Metode sesuai dengan waktu, anggaran, luaran yang ditargetkan, serta fasilitas yang tersedia.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Kesesuaian metode dengan waktu, RAB, luaran dan fasilitas',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Metode sinkron dengan waktu, luaran & fasilitas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KesesuaianWaktuRabLuaranFasilitasModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek",
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Potensi ketercapaian luaran yang dijanjikan',
            subtitle:
                'Kemungkinan luaran penelitian dapat tercapai sesuai target.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Potensi ketercapaian luaran yang dijanjikan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Potensi ketercapaian 25% s.d 50%",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass:
                        PotensiKetercapaianLuaranDijanjikanModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Desain prototipe/model dan Feasibility Study',
            subtitle:
                'Kualitas desain prototipe atau model serta studi kelayakan yang mendukung penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Desain prototipe/model dan Feasibility Study',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Sesuai",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: ModelFeasibilityStudyModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kesesuaian target TKT',
            subtitle:
                'Ketepatan target Tingkat Kesiapan Teknologi (TKT) sesuai dengan usulan penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kesesuaian target TKT',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Sesuai",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KeseuaianTktModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kredibilitas mitra dan bentuk dukungan',
            subtitle:
                'Reputasi dan komitmen mitra dalam mendukung pelaksanaan penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kredibilitas mitra dan bentuk dukungan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Tidak ada mitra",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KredibilitasMitraDukunganModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kebaruan referensi',
            subtitle:
                'Tingkat kekinian referensi yang digunakan dalam mendukung penelitian.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kebaruan referensi',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Software",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KebaharuanReferensiModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Relevansi dan kualitas referensi',
            subtitle: 'Kesesuaian dan kualitas sumber pustaka yang digunakan.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Relevansi dan kualitas referensi',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Sebagian referensi tidak relevan",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RelevansiKualitasReferensiModel.empty(),
                  ),
                ),
              );
            },
            tags: [
              "Hibah Penelitian Internal",
              "Hibah Penelitian Kemendikbut Ristek"
            ],
            icon: Icons.school,
          ),

          // --- PKM ---
          _ListService(
            title: 'Ketajaman analisis situasi permasalahan mitra sasaran',
            subtitle: 'Kejelasan analisis kondisi dan kebutuhan mitra sasaran.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Ketajaman analisis situasi permasalahan mitra sasaran',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Analisis situasi permasalahan mitra sasaran jelas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KetajamanAnalisisModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Rumusan masalah prioritas mitra',
            subtitle:
                'Kesesuaian masalah yang dirumuskan dengan prioritas kebutuhan mitra.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Rumusan masalah prioritas mitra',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Rumusan masalah prioritas mitra jelas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: RumusanPrioritasMitraModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kesesuaian solusi dengan permasalahan mitra',
            subtitle:
                'Ketepatan solusi yang ditawarkan dalam menjawab permasalahan mitra.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kesesuaian solusi dengan permasalahan mitra',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Rumusan masalah prioritas mitra jelas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KesesuaianSolusiMasalahMitraModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Metode dan rencana kegiatan yang ditawarkan',
            subtitle:
                'Kejelasan metode dan tahapan kegiatan dalam program PKM.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Metode dan rencana kegiatan yang ditawarkan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Metode & rencana kegiatan yg ditawarkan tidak sesuai dengan permasalahan prioritas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: MetodeRencanaKegiatanModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title:
                'Kesesuaian penugasan, kompetensi tim pelaksana dan mahasiswa',
            subtitle:
                'Pembagian tugas yang sesuai dengan kompetensi tim dan peran mahasiswa.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title:
                        'Kesesuaian penugasan, kompetensi tim pelaksana dan mahasiswa',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Penugasan, kompetensi tim pelaksanaan & mahasiswa sesuai",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KesesuaianPenugasanModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kualitas Ipteks yang ditawarkan (hasil penelitian)',
            subtitle:
                'Kualitas hasil penelitian yang digunakan untuk mendukung solusi PKM.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kualitas Ipteks yang ditawarkan (hasil penelitian)',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Kualitas ipteks yg ditawarkan kurang baik & tidak sesuai kebutuhan",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KesesuaianIpteksModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Luaran artikel jurnal atau prosiding seminar',
            subtitle: 'Keluaran berupa artikel ilmiah dari kegiatan PKM.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Luaran artikel jurnal atau prosiding seminar',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Kualitas ipteks yg ditawarkan kurang baik & tidak sesuai kebutuhan",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: LuaranArtikelModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Artikel media massa',
            subtitle:
                'Publikasi kegiatan PKM pada media massa cetak atau online.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Artikel media massa',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Tidak ada link media massa yg dituju",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: ArtikelMediaMassaModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Video kegiatan',
            subtitle: 'Dokumentasi video pelaksanaan kegiatan PKM.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Video kegiatan',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder: "misal: Ada link youtube yg dituju",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: VideoKegiatanModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Peningkatan level keberdayaan mitra',
            subtitle:
                'Dampak kegiatan PKM dalam meningkatkan kapasitas dan kemandirian mitra.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Peningkatan level keberdayaan mitra',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Penjelasan rencana peningkatan keberdayaan mitra tidak sesuai dengan permasalahan mitra sasaran",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: PeningkatanKeberdayaanMitraModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kewajaran tahapan target dan capaian luaran wajib',
            subtitle:
                'Kesesuaian tahapan program dengan target dan luaran wajib PKM.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kewajaran tahapan target dan capaian luaran wajib',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Urutan tahapan target capaian luaran wajib jelas",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KewajaranTahapanTargetModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
          _ListService(
            title: 'Kesesuaian jadwal',
            subtitle: 'Kelayakan jadwal pelaksanaan PKM sesuai dengan rencana.',
            onClick: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SimpleCrudv1(
                    title: 'Kesesuaian jadwal',
                    formInput: [
                      FormInput(
                        keyState: "nama",
                        title: "Nama",
                        accessor: "label",
                        placeholder:
                            "misal: Penjadwalan sesuai dengan tahapan & waktu pelaksanaan",
                        required: true,
                      ),
                      FormInput(
                        keyState: "skor",
                        title: "Nilai",
                        accessor: "skor",
                        type: "number",
                        required: true,
                      ),
                    ],
                    targetUrl: "https://google.com",
                    targetUrlList: "https://google.com",
                    casterClass: KesesuaianJadwalModel.empty(),
                  ),
                ),
              );
            },
            tags: ["Hibah PKM Internal", "Hibah PKM Kemendikbut Ristek"],
            icon: Icons.school,
          ),
        ],
      ),
    ];

    return Stack(
      children: [
        Column(
          children: [
            // header + tombol close
            Padding(
              key: _rowKey,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Text(
                    "Fitur Lainnya",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context), // close manual
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // konten scrollable
            Expanded(
              child: CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: SizedBox(height: 80)),

                  for (final section in featureSections) ...[
                    // Bagian Judul & Deskripsi
                    if (section.services.any((s) => _matchesQuery(s, query)))
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20.0,
                            vertical: 18.0,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                section.subtitle,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),

                    // Bagian List Service
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final item = section.services[index];

                          if (!_matchesQuery(item, query)) {
                            return const SizedBox.shrink();
                          }
                          return InkWell(
                            onTap: item.onClick,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0,
                                    vertical: 12.0,
                                  ),
                                  child: Row(
                                    children: [
                                      _LeadingRoundedIcon(icon: item.icon),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              item.subtitle,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Wrap(
                                              spacing: 6,
                                              runSpacing: 6,
                                              children: [
                                                for (final tag in item.tags)
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 10,
                                                      vertical: 4,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.blue[50],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      border: Border.all(
                                                          color: Colors.blue),
                                                    ),
                                                    child: Text(
                                                      tag,
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.blue,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                    height: 1, indent: 18, endIndent: 18),
                              ],
                            ),
                          );
                        },
                        childCount: section.services.length,
                      ),
                    ),
                  ],

                  // Tambah padding bawah
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          top: _rowHeight,
          left: 0,
          right: 0,
          child: Container(
            color: Colors.white.withOpacity(0.96),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 20,
              ),
              child: Center(
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(24),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      setState(() => query = val);
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari fitur...',
                      prefixIcon: const Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TopServiceTile extends StatelessWidget {
  final _ServiceItem item;
  const _TopServiceTile({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double iconBoxSize = (width >= 600) ? 76 : 60;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconBoxSize,
          height: iconBoxSize,
          decoration: BoxDecoration(
            color: item.bgColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Center(
            child: Icon(
              item.icon,
              size: iconBoxSize * 0.55,
              color: item.bgColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Flexible(
          child: Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _LeadingRoundedIcon extends StatelessWidget {
  final IconData icon;
  const _LeadingRoundedIcon({required this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 28,
          color: Colors.blue.shade700,
        ),
      ),
    );
  }
}

class _ServiceItem {
  final String title;
  final IconData icon;
  final Color bgColor;
  const _ServiceItem(this.title, this.icon, this.bgColor);
}

class _ListService {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> tags;
  final VoidCallback onClick;
  _ListService({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tags,
    required this.onClick,
  });
}

class FeatureSection {
  final String title;
  final String subtitle;
  final List<_ListService> services;

  const FeatureSection({
    required this.title,
    required this.subtitle,
    required this.services,
  });
}
