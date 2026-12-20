// DolapAsistanı uygulama girişi, tema ve alt menü navigasyonu.
import 'package:flutter/material.dart';

import 'data/app_store.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/wardrobe_screen.dart';
import 'theme/app_theme.dart';

void main() {
  // Uygulamayı bellek içi mağaza ile başlatır.
  runApp(DolapAsistaniApp(store: AppStore()));
}

class DolapAsistaniApp extends StatelessWidget {
  const DolapAsistaniApp({super.key, required this.store});

  final AppStore store;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      store: store,
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          return MaterialApp(
            title: 'DolapAsistanı',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: store.themeMode,
            home: const MainShell(),
          );
        },
      ),
    );
  }
}

// Alt NavigationBar ile üç ana sekmeyi yöneten kabuk.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = <Widget>[
    HomeScreen(),
    WardrobeScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) {
          setState(() => _index = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Kombin',
          ),
          NavigationDestination(
            icon: Icon(Icons.checkroom_outlined),
            selectedIcon: Icon(Icons.checkroom),
            label: 'Dolabım',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ayarlar',
          ),
        ],
      ),
    );
  }
}
