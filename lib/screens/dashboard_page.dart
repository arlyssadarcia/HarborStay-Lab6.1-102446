import 'package:flutter/material.dart';

import '../theme/harbor_theme.dart';
import '../widgets/harbor_photo.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, this.onNavigate});

  /// Shell tab indexes: 0 Home, 1 Rooms, 2 Book, 3 Account
  final ValueChanged<int>? onNavigate;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? _checkIn;
  DateTime? _checkOut;

  String _fmt(DateTime? d) {
    if (d == null) return 'Select date';
    return '${d.day}/${d.month}/${d.year}';
  }

  Future<void> _pickCheckIn() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _checkIn ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _checkIn = picked;
        if (_checkOut != null && !_checkOut!.isAfter(picked)) {
          _checkOut = null;
        }
      });
    }
  }

  Future<void> _pickCheckOut() async {
    final start = _checkIn ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _checkOut ?? start.add(const Duration(days: 1)),
      firstDate: start.add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 400)),
    );
    if (picked != null) {
      setState(() => _checkOut = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Welcome ashore',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        const Text(
          'Harbor Stay, calm luxury by the coast.',
          style: TextStyle(color: HarborColors.muted),
        ),
        const SizedBox(height: 20),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HarborPhoto(
                asset: 'assets/images/hotel_banner.jpg',
                kind: HarborPhotoKind.banner,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [HarborColors.oceanDeep, HarborColors.sea],
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Harbor Stay',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Ocean-view rooms, coastal dining, and quiet mornings.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _QuickCard(
                icon: Icons.king_bed_outlined,
                label: 'Browse rooms',
                onTap: () => widget.onNavigate?.call(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickCard(
                icon: Icons.event_available_outlined,
                label: 'Book a stay',
                onTap: () => widget.onNavigate?.call(2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Plan your stay',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Select check-in and check-out dates',
                  style: TextStyle(color: HarborColors.muted),
                ),
                const SizedBox(height: 8),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.login,
                    color: HarborColors.oceanDeep,
                  ),
                  title: const Text('Check-in'),
                  subtitle: Text(_fmt(_checkIn)),
                  trailing: const Icon(Icons.calendar_month_outlined),
                  onTap: _pickCheckIn,
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.logout,
                    color: HarborColors.oceanDeep,
                  ),
                  title: const Text('Check-out'),
                  subtitle: Text(_fmt(_checkOut)),
                  trailing: const Icon(Icons.calendar_month_outlined),
                  onTap: _pickCheckOut,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stay snapshot',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.wb_sunny_outlined,
                    color: HarborColors.sea,
                  ),
                  title: Text('Season highlight'),
                  subtitle: Text('Ocean breeze packages this month'),
                ),
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.star_outline,
                    color: HarborColors.sandAccent,
                  ),
                  title: Text('Guest favourites'),
                  subtitle: Text('Deluxe Sea View · Suite · Family'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HarborPhoto(asset: 'assets/images/lobby.jpg'),
              const ListTile(
                title: Text('Lobby & arrival'),
                subtitle: Text('Warm wood, soft light, coastal calm'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          child: Column(
            children: [
              Icon(icon, color: HarborColors.oceanDeep, size: 28),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}