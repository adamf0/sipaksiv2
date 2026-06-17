import 'package:flutter/foundation.dart';
import 'package:sipaksi/PenelitianHibah/Data/PenelitianHibahModel.dart';

class PenelitianProvider with ChangeNotifier {
  String? _uuid;
  PenelitianHibahModel? _data;

  String? get target => _uuid;
  PenelitianHibahModel? get data => _data;

  void open(String uuid) {
    _uuid = uuid;
    notifyListeners();
  }

  void detail(PenelitianHibahModel data) {
    _data = data;
    notifyListeners();
  }
}
