import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NoMember extends StatelessWidget {
  const NoMember({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Column(
            children: [
              SvgPicture.asset(
                'assets/alone.svg',
                width: 160.0,
                height: 160.0,
              ),
              const Text(
                "Belum ada anggota",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
