import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/notifications/notification_service.dart';
import 'core/notifications/notification_navigation.dart';
import 'core/notifications/notification_sync.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final launchPayload = await NotificationService.instance.initialize(
    onNotificationTap: NotificationNavigation.handle,
  );

  runApp(
    const ProviderScope(child: NotificationSync(child: PersonalLockerApp())),
  );

  // Handle a notification that launched Atrium from a terminated state.
  if (launchPayload != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationNavigation.handle(launchPayload);
    });
  }
}

class PersonalLockerApp extends StatelessWidget {
  const PersonalLockerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Atrium',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,

      // Provide Material, Widgets and Cupertino localizations.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en')],
    );
  }
}
