import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Data/Images.dart';

class KategoriWidget extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const KategoriWidget({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul section
          Padding(
            padding: const EdgeInsets.only(
              left: 8,
              right: 8,
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Scroll horizontal
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: SizedBox(
              height: 200, // tinggi card
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    for (var item in items) ...[
                      SizedBox(
                        width: 160, // lebar card
                        child: item,
                      ),
                      const SizedBox(width: 12),
                    ]
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class KategoriCardItem extends StatelessWidget {
  final String title;
  final String role;
  final int? min;
  final int? max;
  final Images? assets;

  const KategoriCardItem({
    super.key,
    required this.title,
    required this.role,
    this.min,
    this.max,
    this.assets,
  });

  @override
  Widget build(BuildContext context) {
    Widget background = assets?.type == "local" && assets?.source != null
        ? ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image(
              image: AssetImage(assets?.source ?? "assets/default.png"),
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          )
        : const Center(
            child: Icon(Icons.image, size: 64, color: Colors.black26),
          );

    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              background,
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 32, // Fixed height for title (2 lines max)
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    MinMaxInfo(min: min, max: max),
                    const SizedBox(height: 4),
                    const JenjangInfo(text: "Lektor"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MinMaxInfo extends StatelessWidget {
  final int? min;
  final int? max;

  const MinMaxInfo({super.key, this.min, this.max});

  @override
  Widget build(BuildContext context) {
    if (min != null && max != null) {
      return InfoRow(icon: Icons.star, text: "$min - $max");
    }

    if (min != null) {
      return InfoRow(icon: Icons.star, text: "$min");
    }

    return const SizedBox.shrink();
  }
}

class JenjangInfo extends StatelessWidget {
  final String? text;

  const JenjangInfo({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return InfoRow(icon: Icons.emoji_events, text: text ?? "-");
  }
}
