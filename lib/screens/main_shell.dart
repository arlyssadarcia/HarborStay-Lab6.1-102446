import 'package:flutter/material.dart';

import '../theme/harbor_theme.dart';
import 'dashboard_page.dart';
import 'room_list_page.dart';
import 'booking_page.dart';
import 'account_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _titles = ['Dashboard', 'Rooms', 'Book', 'Account'];

  void _goTo(int index) => setState(() => _index = index);

  List<Widget> get _pages => [
    DashboardPage(onNavigate: _goTo),
    const RoomListPage(),
    const BookingPage(),
    const AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [HarborColors.oceanDeep, HarborColors.sea],
                ),
              ),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Harbor Stay',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard_outlined),
              title: const Text('Dashboard'),
              onTap: () {
                Navigator.pop(context);
                _goTo(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.king_bed_outlined),
              title: const Text('Rooms'),
              onTap: () {
                Navigator.pop(context);
                _goTo(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.event_available_outlined),
              title: const Text('Book'),
              onTap: () {
                Navigator.pop(context);
                _goTo(2);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Account'),
              onTap: () {
                Navigator.pop(context);
                _goTo(3);
              },
            ),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('FAQ - next'),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [HarborColors.foam, HarborColors.cream],
          ),
        ),
        child: _pages[_index],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.king_bed_outlined),
            selectedIcon: Icon(Icons.king_bed),
            label: 'Rooms',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_available_outlined),
            selectedIcon: Icon(Icons.event_available),
            label: 'Book',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outlined),
            selectedIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
