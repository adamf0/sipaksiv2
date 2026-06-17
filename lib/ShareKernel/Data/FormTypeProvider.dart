import 'package:flutter/foundation.dart';

class FormTypeProvider with ChangeNotifier {
  String? _type; // hibah, pkm
  String? _category; //internal, nasional

  String? get type => _type;
  String? get category => _category;

  void setType(String type) {
    _type = type;
    notifyListeners();
  }

  void setCategory(String category) {
    _category = category;
    notifyListeners();
  }
}
