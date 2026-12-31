import 'package:flutter/material.dart';
import 'providers/thought_provider.dart';
import 'screens/dump_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class ThoughtDumpApp extends StatefulWidget {
  const ThoughtDumpApp({super.key});

  @override
  State<ThoughtDumpApp> createState() => _ThoughtDumpAppState();
}

class _ThoughtDumpAppState extends State<ThoughtDumpApp> {
  final ThoughtProvider _provider = ThoughtProvider();
  int _currentIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _provider.load();
  }

  @override
  void dispose() {
    _provider.dispose();
    super.dispose();
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final screens = <Widget>[
          DumpScreen(provider: _provider),
          JournalScreen(provider: _provider),
          InsightsScreen(provider: _provider),
          SettingsScreen(
            provider: _provider,
            themeMode: _themeMode,
            onThemeModeChanged: _setThemeMode,
          ),
        ];

        return MaterialApp(
          title: 'ThoughtDump',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _themeMode,
          home: Scaffold(
            body: IndexedStack(
              index: _currentIndex,
              children: screens,
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) =>
                  setState(() => _currentIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.mic_none_rounded),
                  selectedIcon: Icon(Icons.mic_rounded),
                  label: 'Dump',
                ),
                NavigationDestination(
                  icon: Icon(Icons.book_outlined),
                  selectedIcon: Icon(Icons.book_rounded),
                  label: 'Journal',
                ),
                NavigationDestination(
                  icon: Icon(Icons.insights_outlined),
                  selectedIcon: Icon(Icons.insights_rounded),
                  label: 'Insights',
                ),
                NavigationDestination(
                  icon: Icon(Icons.lock_outline_rounded),
                  selectedIcon: Icon(Icons.lock_rounded),
                  label: 'Safe',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
