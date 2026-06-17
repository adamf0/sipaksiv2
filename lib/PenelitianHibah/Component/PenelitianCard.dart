import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Component/StatusWidget.dart';
import 'package:sipaksi/PenelitianHibah/Data/PenelitianHibahModel.dart';
import 'package:sipaksi/ShareKernel/Formatter/DateFormatter.dart';

class PenelitianCard extends StatelessWidget {
  final VoidCallback onMorePressed;
  final PenelitianHibahModel data;

  const PenelitianCard({
    super.key,
    required this.onMorePressed,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    Widget background = data.assets.type == "local"
        ? ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Stack(
              children: [
                Image(
                  image: AssetImage(data.assets.source.isNotEmpty
                      ? data.assets.source
                      : "assets/default.png"),
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: StatusWidget.fromStatus(data.status),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: onMorePressed,
                      icon: Icon(
                        Icons.more_vert,
                        color: Colors.black,
                        size: 20,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: data.isMember ? 10 : 0,
                  child: Row(
                    children: [
                      if (data.isMember)
                        StatusWidget.custom(
                          icon: Icon(
                            Icons.people,
                            color: Colors.white,
                            size: 14,
                          ),
                          label: "Member",
                          colorBg: Colors.green,
                          colorText: Colors.white,
                        ),
                      SizedBox(width: 10),
                      StatusWidget.custom(
                        icon: Icon(
                          Icons.cloud_done,
                          color: Colors.white,
                          size: 14,
                        ),
                        label: "Import",
                        colorBg: Colors.green,
                        colorText: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        : const Center(
            child: Icon(Icons.image, size: 64, color: Colors.black26),
          );

    return Container(
      margin: EdgeInsets.only(bottom: 20),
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
                    data.judul,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: Colors.grey.shade400,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      data.pengaju?.nama ?? "Tidak diketahui",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.tag,
                      color: Colors.grey.shade400,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      data.kelompokSkema.label,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_month,
                      color: Colors.grey.shade400,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      formatTanggalFromString(data.tanggal),
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
