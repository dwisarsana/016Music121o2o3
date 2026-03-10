import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'services/shared_preferences_service.dart';
import 'theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/production/production_screen.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefsService = SharedPreferencesService();
  await prefsService.init();

  runApp(
    ChangeNotifierProvider.value(
      value: prefsService,
      child: const MusicStudioApp(),
    ),
  );
}

class MusicStudioApp extends StatelessWidget {
  const MusicStudioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Music Studio AI',
      theme: AppTheme.themeData,
      home: const MainTabScaffold(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainTabScaffold extends StatelessWidget {
  const MainTabScaffold({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: AppTheme.graphitePanel.withOpacity(0.8),
        activeColor: AppTheme.audioPurple,
        inactiveColor: CupertinoColors.systemGrey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.slider_horizontal_3),
            label: 'Studio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.clock),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        switch (index) {
          case 0:
            return CupertinoTabView(builder: (context) => const HomeScreen());
          case 1:
            return CupertinoTabView(
              builder: (context) => const ProductionScreen(),
            );
          case 2:
            return CupertinoTabView(
              builder: (context) => const HistoryScreen(),
            );
          case 3:
            return CupertinoTabView(
              builder: (context) => const SettingsScreen(),
            );
          default:
            return CupertinoTabView(builder: (context) => const HomeScreen());
        }
      },
    );
  }
}
