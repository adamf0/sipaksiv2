import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage1 extends StatefulWidget {
  const PenelitianHibahFormStage1({super.key});

  @override
  State<PenelitianHibahFormStage1> createState() =>
      _PenelitianHibahFormStage1State();
}

class _PenelitianHibahFormStage1State extends State<PenelitianHibahFormStage1> {
  final TextEditingController _judulController = TextEditingController();
  DateTime today = DateTime.now();
  SlideStatus statusUpdate = SlideStatus.idle;

  @override
  void initState() {
    super.initState();
    _judulController.text = '';
  }

  bool isValid() {
    return _judulController.text.isNotEmpty && today.toString().isNotEmpty;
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
            "Penelitian",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Label(
                  title: "Judul Penelitian",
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
                const SizedBox(height: 8),
                const Label(
                  title: "Tanggal Pengajuan",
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
                  status: statusUpdate,
                  enabled: isValid(),
                  onUnlockRequested: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
