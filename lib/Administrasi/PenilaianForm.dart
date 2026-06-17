import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/Administrasi/Data/Penilaian.dart';
import 'package:sipaksi/ShareKernel/Data/FormTypeProvider.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianProvider.dart';
import 'package:sipaksi/ShareKernel/Data/PenilaianModel.dart';
import 'package:sipaksi/PenelitianHibah/Component/CutomRadio.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';
import 'package:sipaksi/ShareKernel/Data/KeyValOption.dart';

class PenilaianForm extends StatefulWidget {
  const PenilaianForm({
    super.key,
  });

  @override
  _PenilaianFormState createState() => _PenilaianFormState();
}

class _PenilaianFormState extends State<PenilaianForm>
    with AutomaticKeepAliveClientMixin<PenilaianForm> {
  List<KeyValOption> penilaianOptions = [
    KeyValOption(key: 'ada dan sesuai', val: 'ada dan sesuai'),
    KeyValOption(key: 'ada tapi tidak sesuai', val: 'ada tapi tidak sesuai'),
    KeyValOption(key: 'tidak ada', val: 'tidak ada'),
  ];
  List<KeyValOption> keputusanOptions = [
    KeyValOption(key: 'terima', val: 'terima'),
    KeyValOption(key: 'perlu perbaikan', val: 'perlu perbaikan'),
  ];
  KeyValOption? keputusan;

  TextEditingController catatanController = TextEditingController();
  late List<PenilaianModel> lists;

  SlideStatus statusUpdate = SlideStatus.idle;

  @override
  void initState() {
    super.initState();
    final formTypeProvider = context.read<FormTypeProvider>();
    final penelitianProvider = context.read<PenelitianProvider>();

    lists = switch (formTypeProvider.type?.toLowerCase()) {
      "hibah" => listPenilaianInternal,
      "pkm" => listPenilaianPKM,
      _ => [],
    };

    print("kelompokSkema: ${penelitianProvider.data?.kelompokSkema.label}");
    lists = lists
        .where((it) =>
            !it.targetIn.contains(penelitianProvider.data?.kelompokSkema.label))
        .toList();
  }

  @override
  void dispose() {
    lists.forEach((item) => item.selected = null);
    catatanController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true; // Keeps the state alive

  bool isValid() {
    int count = lists.where((it) => it.selected != null).length;
    return count == 21 && keputusan != null;
  }

  void _submit() {
    setState(() {
      statusUpdate = SlideStatus.loading;
    });

    // Simulasi API call 2 detik
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        statusUpdate = SlideStatus.success;
      });

      // Tutup sheet setelah sukses, kasih delay dikit biar animasi check sempat tampil
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;

        // Reset state setelah sheet tertutup
        setState(() {
          statusUpdate = SlideStatus.idle;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...lists
                  .map((PenilaianModel it) {
                    return [
                      Label(
                        title: it.val,
                        requirement: true,
                      ),
                      CustomRadio<KeyValOption>(
                        options: penilaianOptions,
                        selected: penilaianOptions
                                .where((op) => op.key == it.selected)
                                .isNotEmpty
                            ? penilaianOptions
                                .firstWhere((op) => op.key == it.selected)
                            : null,
                        onSelected: (value) {
                          setState(() {
                            it.selected = value.key;
                          });
                        },
                        getLabel: (item) => item.val,
                        getUuid: (item) => item.key,
                      ),
                      const SizedBox(height: 8),
                    ];
                  })
                  .expand((element) => element)
                  .toList(),
              Divider(),
              Label(
                title: "Keputusan",
                requirement: true,
              ),
              CustomRadio<KeyValOption>(
                options: keputusanOptions,
                selected: keputusan,
                onSelected: (value) {
                  setState(() {
                    keputusan = value;
                  });
                },
                getLabel: (item) => item.val,
                getUuid: (item) => item.key,
              ),
              const SizedBox(height: 8),
              Label(
                title: "Catatan",
              ),
              TextFormField(
                controller: catatanController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "masukkan catatannya",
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
                maxLines: 5,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 16),
              SlideToUnlock(
                status: statusUpdate,
                enabled: isValid(),
                onUnlockRequested: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
