import 'package:flutter/material.dart';
import 'package:sipaksi/PenelitianHibah/Data/DosenModel.dart';
import 'package:sipaksi/ShareKernel/Component/InfoRow.dart';
import 'package:sipaksi/ShareKernel/Data/ImageBackground.dart';
import 'package:sipaksi/ShareKernel/Data/Images.dart';

enum DosenCardMode { delete, add }

class DosenCardItem extends StatelessWidget {
  final DosenModel dosen;
  final DosenCardMode mode;
  final VoidCallback? onPressed;
  final bool isLoading;

  const DosenCardItem._({
    super.key,
    required this.dosen,
    required this.mode,
    this.onPressed,
    this.isLoading = false,
  });

  /// Factory for delete mode
  factory DosenCardItem.deletable({
    Key? key,
    required DosenModel dosen,
    required VoidCallback onDelete,
    bool isDeleting = false,
  }) {
    return DosenCardItem._(
      key: key,
      dosen: dosen,
      mode: DosenCardMode.delete,
      onPressed: onDelete,
      isLoading: isDeleting,
    );
  }

  /// Factory for add mode
  factory DosenCardItem.addable({
    Key? key,
    required DosenModel dosen,
    required VoidCallback onAdd,
  }) {
    return DosenCardItem._(
      key: key,
      dosen: dosen,
      mode: DosenCardMode.add,
      onPressed: onAdd,
    );
  }

  @override
  Widget build(BuildContext context) {
    Images assets = Images(
      source: ImageBackground().getRandomAvatarAsset(dosen.jenisKelamin == "L"),
      type: "local",
    );

    Widget avatar = assets.type == "local"
        ? ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 100),
              child: Image.asset(
                assets.source,
                fit: BoxFit.cover,
                width: 100,
              ),
            ),
          )
        : const SizedBox(
            width: 100,
            child: Center(
              child: Icon(Icons.image, size: 64, color: Colors.black26),
            ),
          );

    return IntrinsicHeight(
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            avatar,
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoRow(
                      icon: Icons.assignment_ind,
                      text: dosen.nidn,
                    ),
                    const SizedBox(height: 4),
                    InfoRow(
                      icon: Icons.person,
                      text: dosen.nama,
                    ),
                    const SizedBox(height: 4),
                    InfoRow(
                      icon: Icons.apartment,
                      text: dosen.fakultas ?? "fakultas tidak ditemukan",
                    ),
                    const SizedBox(height: 4),
                    InfoRow(
                      icon: Icons.school,
                      text: dosen.prodi ?? "prodi tidak ditemukan",
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: _buildActionButton(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    if (isLoading) {
      return const SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    switch (mode) {
      case DosenCardMode.delete:
        return TextButton(
          onPressed: onPressed,
          child: const Text(
            "Hapus Anggota",
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        );
      case DosenCardMode.add:
        return TextButton(
          onPressed: onPressed,
          child: const Text(
            "Tambahkan Sebagai Anggota",
            style: TextStyle(
              color: Colors.blue,
              fontSize: 12,
            ),
          ),
        );
    }
  }
}
