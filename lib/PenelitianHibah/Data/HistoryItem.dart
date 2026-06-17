import 'package:sipaksi/ShareKernel/Data/JsonCastable.dart';
import 'package:sipaksi/ShareKernel/Data/PenelitianStatus.dart';

class HistoryItem implements JsonCastable {
  final DateTime waktu;
  final String title;
  final String description;
  final PenelitianStatus status;

  HistoryItem({
    required this.waktu,
    required this.title,
    required this.description,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'waktu': waktu,
      'title': title,
      'description': description,
      'status': status,
    };
  }

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      waktu: json['waktu'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
    );
  }
  factory HistoryItem.empty() {
    return HistoryItem(
      waktu: DateTime.now(),
      title: '',
      description: '',
      status: PenelitianStatus.draf,
    );
  }
}
