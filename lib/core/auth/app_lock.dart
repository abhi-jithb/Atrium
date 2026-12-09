import 'package:material_ui/material_ui.dart';

import 'biometric_service.dart';

class AppLock extends StatefulWidget {
  const AppLock({required this.child, super.key});

  final Widget child;

  @override
  State<AppLock> createState() => _AppLockState();
}

class _AppLockState extends State<AppLock> with WidgetsBindingObserver {
  final BiometricService _biometricService = BiometricService();

  bool _isLocked = true;
  bool _isAuthenticating = false;
  bool _hasAttemptedAuthentication = false;
  String? _errorMessage;
  bool _wasBackgrounded = false;

  static const _deepSea = Color(0xFF071A2E);
  static const _ocean = Color(0xFF0E3A5C);
  static const _parchment = Color(0xFFF2DFB0);
  static const _gold = Color(0xFFFFC43D);
  static const _strawRed = Color(0xFFC62828);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    // Request authentication after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authenticate();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if (!_isAuthenticating) {
        _wasBackgrounded = true;
        _lockApp();
      }
    }

    if (state == AppLifecycleState.resumed && _wasBackgrounded) {
      _wasBackgrounded = false;
      _authenticate();
    }
  }

  void _lockApp() {
    if (!mounted || _isLocked) return;

    setState(() {
      _isLocked = true;
      _errorMessage = null;
    });
  }

  Future<void> _authenticate() async {
    if (!mounted || _isAuthenticating) return;

    setState(() {
      _isAuthenticating = true;
      _errorMessage = null;
    });

    try {
      final isSupported = await _biometricService.isDeviceSupported();

      if (!isSupported) {
        if (!mounted) return;

        setState(() {
          _errorMessage =
              'Device authentication is not available. '
              'Please configure a screen lock on your device.';
        });

        return;
      }

      final authenticated = await _biometricService.authenticate();

      if (!mounted) return;

      if (authenticated) {
        setState(() {
          _isLocked = false;
          _hasAttemptedAuthentication = true;
          _errorMessage = null;
        });
      } else {
        setState(() {
          _isLocked = true;
          _hasAttemptedAuthentication = true;
          _errorMessage = 'Authentication cancelled. Please try again.';
        });
      }
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLocked = true;
        _hasAttemptedAuthentication = true;
        _errorMessage = 'Authentication failed. Please try again.';
      });

      debugPrint('Atrium authentication error: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isAuthenticating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLocked) {
      return widget.child;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: _deepSea,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [_deepSea, _ocean],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.lock_outline, size: 42, color: _gold),

                    const SizedBox(height: 24),

                    const Text(
                      'Atrium',
                      style: TextStyle(
                        color: _parchment,
                        fontFamily: 'serif',
                        fontWeight: FontWeight.w900,
                        fontSize: 32,
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Your Personal Locker',
                      style: TextStyle(
                        color: _gold,
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 48),

                    const Icon(Icons.fingerprint, size: 88, color: _gold),

                    const SizedBox(height: 20),

                    const Text(
                      'Atrium is locked',
                      style: TextStyle(
                        color: _parchment,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Authenticate to access your personal locker.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: _parchment, fontSize: 14),
                    ),

                    if (_errorMessage != null) ...[
                      const SizedBox(height: 20),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: _strawRed, fontSize: 13),
                      ),
                    ],

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _isAuthenticating ? null : _authenticate,
                        icon: _isAuthenticating
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: _deepSea,
                                ),
                              )
                            : const Icon(Icons.fingerprint),
                        label: Text(
                          _isAuthenticating
                              ? 'Authenticating...'
                              : _hasAttemptedAuthentication
                              ? 'Try again'
                              : 'Unlock Atrium',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: _gold,
                          foregroundColor: _deepSea,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
