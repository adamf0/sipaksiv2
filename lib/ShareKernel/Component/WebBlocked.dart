import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WebBlocked extends StatelessWidget {
  const WebBlocked({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/web_blocked.svg',
              width: 200.0,
              height: 200.0,
            ),
            const SizedBox(height: 24),
            const Text(
              "Ups! Halaman ini diblok oleh sistem",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Anda tidak diperbolehkan mengakses halaman ini. "
              "Silakan hubungi administrator untuk informasi lebih lanjut.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 6,
                ),
              ),
              child: const Text(
                "Kembali",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
