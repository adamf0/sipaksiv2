import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotFound extends StatelessWidget {
  const NotFound({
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
                'assets/decision_making.svg',
                width: 160.0,
                height: 160.0,
              ),
              const Text(
                "Tidak ditemukan",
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
