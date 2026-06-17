import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sipaksi/Administrasi/AdminsitasiForm.dart';
import 'package:sipaksi/PenelitianHibah/Component/ActionItemWidget.dart';
import 'package:sipaksi/PenelitianHibah/Data/PenelitianHibahModel.dart';
import 'package:sipaksi/PenelitianHibah/PenelitianHibahForm.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianProvider.dart';
import 'package:sipaksi/ShareKernel/Data/UserRole.dart';
import 'package:sipaksi/Substansi/SubstansiForm.dart';

class ActionManager {
  final BuildContext context;

  ActionManager(this.context);

  List<Widget> getActionsForRole(UserRole? role, PenelitianHibahModel data) {
    switch (role) {
      case UserRole.admin:
        return [
          _createAction(
            icon: Icons.delete,
            label: 'Hapus',
          ),
          _createAction(
            icon: Icons.remove_red_eye,
            label: 'Detail',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => PenelitianHibahForm(),
                ),
              );
            },
          ),
          _createAction(
            icon: Icons.assignment,
            label: 'Penilaian Administrasi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(builder: (_) {
                  return const AdminsitasiForm();
                }),
              );

              WidgetsBinding.instance.addPostFrameCallback((_) {
                Provider.of<PenelitianProvider>(context, listen: false)
                    .detail(data);
              });
            },
          ),
          _createAction(
            icon: Icons.rate_review,
            label: 'Penilaian Substansi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) {
                    return SubstansiForm();
                  },
                ),
              );
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Provider.of<PenelitianProvider>(context, listen: false)
                    .detail(data);
              });
            },
          ),
          _createAction(
            icon: Icons.people,
            label: 'Tambah Reviewer',
          ),
          Divider(),
          _createAction(
            icon: Icons.check_circle,
            label: 'Terima Pendanaan',
          ),
          _createAction(
            icon: Icons.build,
            label: 'Perbaikan Pendanaan',
          ),
          _createAction(
            icon: Icons.block,
            label: 'Tolak Pendanaan',
          ),
          _createAction(
            icon: Icons.replay,
            label: 'Kembali Draf',
          ),
          _createAction(
            icon: Icons.school,
            label: 'Kembali Fakultas',
          ),
          _createAction(
            icon: Icons.grade,
            label: 'Kembali ke Reviewer',
          ),
        ];
      case UserRole.dosenOwn:
        return [
          _createAction(
            icon: Icons.delete,
            label: 'Hapus',
          ),
          _createAction(
            icon: Icons.remove_red_eye,
            label: 'Detail',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => PenelitianHibahForm(),
                ),
              );
            },
          ),
        ];
      case UserRole.fakultas:
        return [
          _createAction(
            icon: Icons.assignment,
            label: 'Penilaian Administrasi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(builder: (_) {
                  return AdminsitasiForm();
                }),
              );

              WidgetsBinding.instance.addPostFrameCallback((_) {
                Provider.of<PenelitianProvider>(context, listen: false)
                    .detail(data);
              });
            },
          ),
          _createAction(
            icon: Icons.rate_review,
            label: 'Penilaian Substansi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(builder: (_) {
                  return const SubstansiForm();
                }),
              );

              WidgetsBinding.instance.addPostFrameCallback((_) {
                Provider.of<PenelitianProvider>(context, listen: false)
                    .detail(data);
              });
            },
          ),
        ];
      case UserRole.dosenMember:
        return [
          _createAction(
            icon: Icons.remove_red_eye,
            label: 'Detail',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => PenelitianHibahForm(),
                ),
              );
            },
          ),
          Divider(),
          _createAction(
            icon: Icons.verified_user,
            label: 'Verif Member',
          ),
          _createAction(
            icon: Icons.cancel,
            label: 'Tolak Member',
          ),
        ];
      case UserRole.fakultas:
        return [
          _createAction(
            icon: Icons.remove_red_eye,
            label: 'Detail',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => PenelitianHibahForm(),
                ),
              );
            },
          ),
          _createAction(
            icon: Icons.assignment,
            label: 'Penilaian Administrasi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(builder: (_) {
                  return AdminsitasiForm();
                }),
              );

              WidgetsBinding.instance.addPostFrameCallback((_) {
                Provider.of<PenelitianProvider>(context, listen: false)
                    .detail(data);
              });
            },
          ),
          Divider(),
          _createAction(
            icon: Icons.replay,
            label: 'Kembali Draf',
          ),
          _createAction(
            icon: Icons.replay,
            label: 'Kembali ke LPPM',
          ),
        ];
      case UserRole.reviewer:
        return [
          _createAction(
            icon: Icons.rate_review,
            label: 'Penilaian Substansi',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const SubstansiForm(),
                ),
              );
            },
          ),
          _createAction(
            icon: Icons.remove_red_eye,
            label: 'Detail',
            onClick: () {
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute<void>(
                  builder: (_) => PenelitianHibahForm(),
                ),
              );
            },
          ),
        ];
      default:
        return [
          const ListTile(
            title: Text('No actions available'),
          ),
        ];
    }
  }

  Widget _createAction(
      {required IconData icon, required String label, VoidCallback? onClick}) {
    final colorScheme = getColorScheme(label);
    return ActionItem(
      icon: icon,
      label: label,
      context: context,
      style: colorScheme,
      onClick: onClick,
    );
  }

  ActionColorScheme getColorScheme(String label) {
    switch (label.toLowerCase()) {
      case 'hapus':
        return ActionColorScheme(Colors.red, Colors.red);
      case 'edit':
        return ActionColorScheme(Colors.orange, Colors.orange);
      case 'verif member':
        return ActionColorScheme(Colors.green, Colors.green);
      case 'tolak member':
      case 'tolak pendanaan':
        return ActionColorScheme(Colors.red, Colors.red);
      case 'penilaian administrasi':
      case 'penilaian substansi':
        return ActionColorScheme(Colors.black54, Colors.black54);
      case 'terima pendanaan':
        return ActionColorScheme(Colors.green, Colors.green);
      case 'perbaikan pendanaan':
        return ActionColorScheme(Colors.deepPurple, Colors.deepPurple);
      case 'kembali draf':
      case 'kembali fakultas':
      case 'kembali ke reviewer':
      case 'kembali ke lppm':
        return ActionColorScheme(Colors.teal, Colors.teal);
      case 'tambah reviewer':
        return ActionColorScheme(Colors.indigo, Colors.indigo);
      case 'detail':
        return ActionColorScheme(Colors.blue, Colors.blue);
      default:
        return ActionColorScheme(Colors.black, Colors.black);
    }
  }
}

class ActionColorScheme {
  final Color iconColor;
  final Color textColor;
  ActionColorScheme(this.iconColor, this.textColor);
}
