import 'package:flutter/foundation.dart';
import 'package:sipaksi/ShareKernel/Data/UserRole.dart';

class RoleProvider with ChangeNotifier {
  UserRole? _role;

  UserRole? get access => _role;

  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }
}
