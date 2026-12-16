import 'dart:convert';

/// Shared contract between the three team members.
/// Only 4 fields. Do NOT add fields without team agreement.
class CvData {
  final String fullName;
  final String section; // section
  final String department; // department
  final String nationalId; // stored as String to keep leading zeros

  const CvData({
    required this.fullName,
    required this.section,
    required this.department,
    required this.nationalId,
  });

  Map<String, String> toMap() => {
        'fullName': fullName,
        'section': section,
        'department': department,
        'nationalId': nationalId,
      };

  factory CvData.fromMap(Map<String, dynamic> map) => CvData(
        fullName: (map['fullName'] ?? '').toString(),
        section: (map['section'] ?? '').toString(),
        department: (map['department'] ?? '').toString(),
        nationalId: (map['nationalId'] ?? '').toString(),
      );

  String toJson() => jsonEncode(toMap());

  factory CvData.fromJson(String source) =>
      CvData.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
