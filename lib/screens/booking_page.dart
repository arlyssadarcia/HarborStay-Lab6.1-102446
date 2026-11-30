import 'package:flutter/material.dart';

import '../theme/harbor_theme.dart';

enum BookRoomType { single, double, deluxe, suite, family }

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime? _checkIn;
  DateTime? _checkOut;
  double _guests = 2;
  BookRoomType _roomType = BookRoomType.deluxe;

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

  void _confirm() {
    if (_checkIn == null || _checkOut == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select check-in and check-out')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Booking request ready'),
        content: Text(
          'Check-in: ${_fmt(_checkIn)}\n'
          'Check-out: ${_fmt(_checkOut)}\n'
          'Guests: ${_guests.round()}\n'
          'Room: ${_roomLabel(_roomType)}\n\n'
          'Design demo, not saved to a server.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Harbor Stay received your booking request'),
                ),
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  String _roomLabel(BookRoomType type) {
    switch (type) {
      case BookRoomType.single:
        return 'Single';
      case BookRoomType.double:
        return 'Double';
      case BookRoomType.deluxe:
        return 'Deluxe';
      case BookRoomType.suite:
        return 'Suite';
      case BookRoomType.family:
        return 'Family';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Book your stay',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 6),
        const Text(
          'Pick dates, guests and a room. Then, confirm.',
          style: TextStyle(color: HarborColors.muted),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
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
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Guests: ${_guests.round()}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Slider(
                  value: _guests,
                  min: 1,
                  max: 6,
                  divisions: 5,
                  label: '${_guests.round()} guests',
                  activeColor: HarborColors.sea,
                  onChanged: (v) => setState(() => _guests = v),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Room type',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                SegmentedButton<BookRoomType>(
                  segments: const [
                    ButtonSegment(
                      value: BookRoomType.single,
                      label: Text('Single'),
                    ),
                    ButtonSegment(
                      value: BookRoomType.double,
                      label: Text('Double'),
                    ),
                    ButtonSegment(
                      value: BookRoomType.deluxe,
                      label: Text('Deluxe'),
                    ),
                  ],
                  selected: {_roomType},
                  onSelectionChanged: (set) {
                    setState(() => _roomType = set.first);
                  },
                ),
                const SizedBox(height: 10),
                SegmentedButton<BookRoomType>(
                  segments: const [
                    ButtonSegment(
                      value: BookRoomType.suite,
                      label: Text('Suite'),
                    ),
                    ButtonSegment(
                      value: BookRoomType.family,
                      label: Text('Family'),
                    ),
                  ],
                  emptySelectionAllowed: true,
                  selected: {
                    if (_roomType == BookRoomType.suite ||
                        _roomType == BookRoomType.family)
                      _roomType,
                  },
                  onSelectionChanged: (set) {
                    if (set.isEmpty) return;
                    setState(() => _roomType = set.first);
                  },
                ),
                const SizedBox(height: 8),
                RadioGroup<BookRoomType>(
                  groupValue: _roomType,
                  onChanged: (BookRoomType? v) {
                    if (v != null) setState(() => _roomType = v);
                  },
                  child: Column(
                    children: BookRoomType.values.map((type) {
                      return RadioListTile<BookRoomType>(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(_roomLabel(type)),
                        value: type,
                        activeColor: HarborColors.sea,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _confirm,
          icon: const Icon(Icons.sailing),
          label: const Text('Request booking'),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
