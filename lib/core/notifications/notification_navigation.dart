import 'notification_payload.dart';
import '../router/app_router.dart';

class NotificationNavigation {
  static void handle(String? rawPayload) {
    final payload = NotificationPayload.decode(rawPayload);

    if (payload == null) return;

    switch (payload.feature) {
      case 'birthday':
        appRouter.go('/birthdays/${payload.recordId}');
        break;

      case 'bike':
        appRouter.go('/bikes/${payload.recordId}');
        break;

      case 'bike_service':
        if (payload.parentId == null) return;

        appRouter.go('/bikes/${payload.parentId}/service/${payload.recordId}');
        break;
    }
  }
}
