import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/Label.dart';
import 'package:sipaksi/ShareKernel/Component/SlideToUnlock.dart';

class PenelitianHibahFormStage8 extends StatefulWidget {
  const PenelitianHibahFormStage8({super.key});

  @override
  State<PenelitianHibahFormStage8> createState() =>
      _PenelitianHibahFormStage8State();
}

class _PenelitianHibahFormStage8State extends State<PenelitianHibahFormStage8> {
  SlideStatus statusUpdate = SlideStatus.idle;
  TextEditingController proposalController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    proposalController.dispose();
    super.dispose();
  }

  bool isValid() {
    return proposalController.text.isNotEmpty;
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
            "Proposal Usulan",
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
                  title: "Link Proposal Usulan",
                  requirement: true,
                ),
                TextFormField(
                  controller: proposalController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "misal: drive.google.com",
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

                // Container(
                //   height: 40,
                //   child: TextField(
                //     controller: proposalController,
                //     onChanged: (value) {
                //       setState(() {});
                //     },
                //     keyboardType: TextInputType.url,
                //     decoration: InputDecoration(
                //       filled: true,
                //       fillColor: Colors.white,
                //       hintText: "misal: drive.google.com",
                //       hintStyle:
                //           const TextStyle(fontSize: 14, color: Colors.grey),
                //       contentPadding: const EdgeInsets.symmetric(
                //         vertical: 0,
                //         horizontal: 12,
                //       ),
                //       border: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(12),
                //         borderSide:
                //             const BorderSide(color: Colors.grey, width: 1),
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(12),
                //         borderSide:
                //             const BorderSide(color: Colors.grey, width: 1),
                //       ),
                //       focusedBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(12),
                //         borderSide:
                //             const BorderSide(color: Colors.blue, width: 2),
                //       ),
                //     ),
                //   ),
                // ),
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
      ),
    );
  }
}
