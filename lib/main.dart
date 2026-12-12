import 'dart:async';
import 'package:flutter/material.dart';
import 'data/aurex_mock_data.dart';
import 'navigation/aurex_router.dart';
import 'theme/aurex_theme.dart';
import 'utils/url_opener.dart';

// ignore: constant_identifier_names
const String ALL_ACCESS_CHECKOUT_URL = 'https://ndroidhub.gumroad.com';
// ignore: constant_identifier_names
const String SINGLE_KIT_GUMROAD_URL = 'https://ndroidhub.gumroad.com/l/aurex-bank-trade';
const int _freeLimit = int.fromEnvironment('FREE_LIMIT', defaultValue: 5);

void main() {
  runApp(const AurexApp());
}

class AurexApp extends StatefulWidget {
  const AurexApp({super.key, this.initialRoute});
  final String? initialRoute;

  @override
  State<AurexApp> createState() => _AurexAppState();
}

class _AurexAppState extends State<AurexApp> {
  final AurexThemeController _themeController = AurexThemeController();

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  String get _resolvedInitialRoute {
    if (widget.initialRoute != null) return widget.initialRoute!;
    final screenParam = Uri.base.queryParameters['screen'];
    if (screenParam != null && screenParam.isNotEmpty) {
      return screenParam.startsWith('/') ? screenParam : '/$screenParam';
    }
    if (Uri.base.queryParameters['mode'] == 'desktop') {
      return '/D011';
    }
    return '/gallery';
  }

  bool get _resolvedInitialDesktopMode {
    final mode = Uri.base.queryParameters['mode'];
    if (mode == 'desktop') return true;
    final screenParam = Uri.base.queryParameters['screen'] ?? '';
    return screenParam.toUpperCase().startsWith('D') ||
        screenParam.toUpperCase().startsWith('/D');
  }

  @override
  Widget build(BuildContext context) {
    return AurexThemeScope(
      controller: _themeController,
      child: AnimatedBuilder(
        animation: _themeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'Aurex Bank & Trade — NdroidHub Studio',
            debugShowCheckedModeBanner: false,
            theme: AurexTheme.lightTheme,
            darkTheme: AurexTheme.darkTheme,
            themeMode: _themeController.themeMode,
            home: _WebShowcaseHome(
              initialRoute: _resolvedInitialRoute,
              initialDesktopMode: _resolvedInitialDesktopMode,
              suppressModal: Uri.base.queryParameters['capture'] == '1',
              rawMode: Uri.base.queryParameters['raw'] == '1',
            ),
          );
        },
      ),
    );
  }
}

class _WebShowcaseHome extends StatefulWidget {
  final String initialRoute;
  final bool initialDesktopMode;
  final bool suppressModal;
  final bool rawMode;

  const _WebShowcaseHome({
    required this.initialRoute,
    required this.initialDesktopMode,
    required this.suppressModal,
    this.rawMode = false,
  });

  @override
  State<_WebShowcaseHome> createState() => _WebShowcaseHomeState();
}

class _WebShowcaseHomeState extends State<_WebShowcaseHome> {
  late bool _isDesktop;
  late String _currentRoute;
  bool _hideBanner = false;
  Timer? _modalTimer;
  bool _modalShown = false;

  @override
  void initState() {
    super.initState();
    _isDesktop = widget.initialDesktopMode;
    _currentRoute = widget.initialRoute;
    _scheduleFreemiumModal();
  }

  @override
  void dispose() {
    _modalTimer?.cancel();
    super.dispose();
  }

  int _routeIndex(String route) {
    final clean = route.replaceAll('/', '').replaceAll('D', '').replaceAll('d', '');
    return int.tryParse(clean) ?? 0;
  }

  void _navigateTo(String route) {
    setState(() {
      _currentRoute = route;
      if (route.toUpperCase().startsWith('/D')) {
        _isDesktop = true;
      } else if (route != '/gallery') {
        _isDesktop = false;
      }
      _modalShown = false;
    });
    _scheduleFreemiumModal();
  }

  void _scheduleFreemiumModal() {
    _modalTimer?.cancel();
    if (widget.suppressModal || _currentRoute == '/gallery') return;
    final idx = _routeIndex(_currentRoute);
    if (idx > _freeLimit) {
      _modalTimer = Timer(const Duration(seconds: 13), () {
        if (!mounted || _modalShown) return;
        _modalShown = true;
        _showGumroadModal();
      });
    }
  }

  void _showGumroadModal() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AurexColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AurexColors.darkBorder),
        ),
        title: const Text('Unlock All 200 Aurex Screens',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
        content: const Text(
          'You are previewing a Pro screen of Aurex Bank & Trade (100 Mobile Flutter + 100 Desktop React/Tailwind + Figma Design System). Get instant access on Gumroad.',
          style: TextStyle(color: AurexColors.darkMuted, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Continue Preview', style: TextStyle(color: AurexColors.darkMuted)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AurexColors.primary, foregroundColor: Colors.white),
            onPressed: () {
              openExternalUrl(SINGLE_KIT_GUMROAD_URL);
              Navigator.of(ctx).pop();
            },
            child: const Text('Buy Full 200-Screen Bundle ↗'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeCtrl = AurexThemeScope.of(context);
    final isDark = themeCtrl.isDark;
    final screenList = _isDesktop ? AurexMockData.desktopScreens : AurexMockData.mobileScreens;
    final currentIdx = (_routeIndex(_currentRoute) - 1).clamp(0, 99);

    if (widget.rawMode) {
      return Scaffold(
        backgroundColor: isDark ? AurexColors.darkCanvas : AurexColors.lightCanvas,
        body: _isDesktop
            ? FittedBox(
                fit: BoxFit.contain,
                child: AurexRouter.buildScreen(_currentRoute, _navigateTo),
              )
            : SizedBox.expand(
                child: Material(
                  color: isDark ? AurexColors.darkCanvas : AurexColors.lightCanvas,
                  child: AurexRouter.buildScreen(_currentRoute, _navigateTo),
                ),
              ),
      );
    }

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF040508) : const Color(0xFFE9ECF4),
      body: Column(
        children: [
          if (!_hideBanner)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isDark ? AurexColors.darkSurface : AurexColors.lightSurface,
                border: Border(
                  bottom: BorderSide(color: isDark ? AurexColors.darkBorder : AurexColors.lightBorder),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    const Text('Aurex Bank & Trade',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    const SizedBox(width: 12),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Mobile (100)', softWrap: false)),
                        ButtonSegment(value: true, label: Text('Desktop (100)', softWrap: false)),
                      ],
                      selected: {_isDesktop},
                      onSelectionChanged: (s) {
                        final desk = s.first;
                        final numStr = (currentIdx + 1).toString().padLeft(3, '0');
                        _navigateTo(desk ? '/D$numStr' : '/$numStr');
                      },
                    ),
                    const SizedBox(width: 12),
                    DropdownButton<String>(
                      value: _currentRoute == '/gallery'
                          ? (_isDesktop ? '/D001' : '/001')
                          : _currentRoute,
                      underline: const SizedBox.shrink(),
                      items: screenList
                          .map((m) => DropdownMenuItem(
                                value: '/${m.id}',
                                child: Text('${m.id} • ${m.title}', style: const TextStyle(fontSize: 12)),
                              ))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) _navigateTo(v);
                      },
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () {
                        final prev = (currentIdx).clamp(1, 100).toString().padLeft(3, '0');
                        _navigateTo(_isDesktop ? '/D$prev' : '/$prev');
                      },
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      onPressed: () {
                        final next = (currentIdx + 2).clamp(1, 100).toString().padLeft(3, '0');
                        _navigateTo(_isDesktop ? '/D$next' : '/$next');
                      },
                      icon: const Icon(Icons.chevron_right),
                    ),
                    TextButton(
                      onPressed: () => _navigateTo('/gallery'),
                      child: const Text('Gallery'),
                    ),
                    IconButton(
                      onPressed: () => themeCtrl.toggle(),
                      icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, size: 18),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AurexColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      onPressed: () => openExternalUrl(SINGLE_KIT_GUMROAD_URL),
                      child: const Text('Buy Single Kit on Gumroad ↗', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 6),
                    OutlinedButton(
                      onPressed: () => openExternalUrl(ALL_ACCESS_CHECKOUT_URL),
                      child: const Text('All-Access Pass', style: TextStyle(fontSize: 12)),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _hideBanner = true),
                      icon: const Icon(Icons.visibility_off_outlined, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _isDesktop
                    ? FittedBox(
                        fit: BoxFit.contain,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: AurexRouter.buildScreen(_currentRoute, _navigateTo),
                        ),
                      )
                    : Container(
                        width: 412,
                        height: 850,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(48),
                          border: Border.all(
                            color: isDark ? const Color(0xFF272A3A) : const Color(0xFFD0D5E2),
                            width: 8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 36,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Material(
                            color: isDark ? AurexColors.darkCanvas : AurexColors.lightCanvas,
                            child: AurexRouter.buildScreen(_currentRoute, _navigateTo),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
