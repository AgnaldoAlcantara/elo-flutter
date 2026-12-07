import 'package:flutter/material.dart';

import '../../widgets/location_gate.dart';
import '../properties/locate_property_page.dart';
import '../visits/visits_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  final _homeKey = GlobalKey<HomePageState>();
  final _visitsKey = GlobalKey<VisitsPageState>();
  late final List<Widget> _pages = [
    HomePage(
      key: _homeKey,
      onOpenProperties: _openPropertySelect,
      onOpenHistory: () => _select(1),
    ),
    VisitsPage(key: _visitsKey),
    const ProfilePage(),
  ];

  void _select(int index) {
    setState(() => _index = index);
    if (index == 0) _homeKey.currentState?.reload();
    if (index == 1) _visitsKey.currentState?.reload();
  }

  Future<void> _openPropertySelect() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const LocationGate(child: LocatePropertyPage()),
      ),
    );
    _homeKey.currentState?.reload();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _index, children: _pages),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: _select,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Início',
        ),
        NavigationDestination(
          icon: Icon(Icons.fact_check_outlined),
          selectedIcon: Icon(Icons.fact_check),
          label: 'Visitas',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Perfil',
        ),
      ],
    ),
  );
}
