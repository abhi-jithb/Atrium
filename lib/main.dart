import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/auth/app_lock.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/notifications/notification_service.dart';
import 'core/notifications/notification_navigation.dart';
import 'core/notifications/notification_sync.dart';
import 'core/widgets/atrium_loading_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final launchPayload = await NotificationService.instance.initialize(
    onNotificationTap: NotificationNavigation.handle,
  );

  runApp(
    const ProviderScope(
      child: NotificationSync(child: AppLock(child: PersonalLockerApp())),
    ),
  );

  // Handle a notification that launched Atrium from a terminated state.
  if (launchPayload != null) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationNavigation.handle(launchPayload);
    });
  }
}

class PersonalLockerApp extends StatefulWidget {
  const PersonalLockerApp({super.key});

  @override
  State<PersonalLockerApp> createState() => _PersonalLockerAppState();
}

class _PersonalLockerAppState extends State<PersonalLockerApp> {
  // How long the loading screen stays up at launch.
  static const _loadingDuration = Duration(milliseconds: 2500);

  bool _showLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(_loadingDuration, () {
      if (mounted) setState(() => _showLoading = false);
    });
  }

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

      // The app builds underneath, so routing and notification taps still
      // work; the loading screen simply fades out on top.
      builder: (context, child) {
        return Stack(
          children: [
            if (child != null) child,
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: _showLoading
                  ? const SizedBox.expand(
                      key: ValueKey('loading'),
                      child: AtriumLoadingScreen(),
                    )
                  : const SizedBox.shrink(key: ValueKey('done')),
            ),
          ],
        );
      },
    );
  }
}
