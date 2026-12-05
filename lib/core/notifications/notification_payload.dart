import 'dart:convert';

class NotificationPayload {
  final String feature;
  final int recordId;
  final int? parentId;

  const NotificationPayload({
    required this.feature,
    required this.recordId,
    this.parentId,
  });

  String encode() {
    return jsonEncode({
      'feature': feature,
      'recordId': recordId,
      'parentId': parentId,
    });
  }

  static NotificationPayload? decode(String? value) {
    if (value == null || value.isEmpty) return null;

    try {
      final data = jsonDecode(value) as Map<String, dynamic>;

      return NotificationPayload(
        feature: data['feature'] as String,
        recordId: data['recordId'] as int,
        parentId: data['parentId'] as int?,
      );
    } catch (_) {
      return null;
    }
  }
}
