import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import 'screens/focus_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/today_screen.dart';
import 'state/kanso_controller.dart';
import 'widgets/frosted_nav_bar.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const KansoApp());
}

class KansoApp extends StatefulWidget {
  const KansoApp({super.key, this.controller});

  final KansoController? controller;

  @override
  State<KansoApp> createState() => _KansoAppState();
}

class _KansoAppState extends State<KansoApp> {
  late final KansoController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? KansoController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final p = _controller.palette;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: p.isDark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          child: CupertinoApp(
            title: 'Kanso',
            debugShowCheckedModeBanner: false,
            theme: CupertinoThemeData(
              brightness: p.isDark ? Brightness.dark : Brightness.light,
              scaffoldBackgroundColor: p.background,
              primaryColor: p.ink,
            ),
            home: KansoShell(controller: _controller),
          ),
        );
      },
    );
  }
}

class KansoShell extends StatelessWidget {
  const KansoShell({
    super.key,
    required this.controller,
  });

  final KansoController controller;

  @override
  Widget build(BuildContext context) {
    final p = controller.palette;

    return CupertinoPageScaffold(
      backgroundColor: p.background,
      child: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: KeyedSubtree(
              key: ValueKey(controller.selectedTab),
              child: switch (controller.selectedTab) {
                0 => TodayScreen(controller: controller),
                1 => FocusScreen(controller: controller),
                _ => InsightsScreen(controller: controller),
              },
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FrostedNavBar(
              palette: p,
              selectedIndex: controller.selectedTab,
              onSelect: controller.setTab,
            ),
          ),
        ],
      ),
    );
  }
}
