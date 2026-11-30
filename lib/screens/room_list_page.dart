import 'package:flutter/material.dart';

import '../theme/harbor_theme.dart';

enum RoomType { any, single, double, deluxe, suite, family }

class _Room {
  const _Room({
    required this.name,
    required this.type,
    required this.price,
    required this.amenities,
    required this.subtitle,
    required this.details,
  });

  final String name;
  final RoomType type;
  final double price;
  final Set<String> amenities;
  final String subtitle;
  final String details;
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  RoomType _selectedType = RoomType.any;
  double _maxBudget = 500;
  final Set<String> _selectedAmenities = {};
  final Set<int> _expandedIndexes = {};

  static const _amenityOptions = ['Wi-Fi', 'Breakfast', 'Parking', 'Pool'];

  static const _rooms = [
    _Room(
      name: 'Coastal Single',
      type: RoomType.single,
      price: 120,
      amenities: {'Wi-Fi'},
      subtitle: 'Cozy rest for solo travellers',
      details: 'One twin bed, work desk, and soft coastal lighting. Ideal for short stays.',
    ),
    _Room(
      name: 'Breeze Double',
      type: RoomType.double,
      price: 180,
      amenities: {'Wi-Fi', 'Breakfast'},
      subtitle: 'Soft light and quiet nights',
      details: 'Queen bed, breakfast for two, and a calm room facing the garden court.',
    ),
    _Room(
      name: 'Harbor Deluxe',
      type: RoomType.deluxe,
      price: 260,
      amenities: {'Wi-Fi', 'Breakfast', 'Parking'},
      subtitle: 'Spacious calm with parking included',
      details: 'King bed, lounge corner, complimentary parking, and premium toiletries.',
    ),
    _Room(
      name: 'Azure Suite',
      type: RoomType.suite,
      price: 420,
      amenities: {'Wi-Fi', 'Breakfast', 'Parking', 'Pool'},
      subtitle: 'Luxury suite facing the ocean',
      details: 'Separate living area, ocean view, pool access, and evening turndown service.',
    ),
    _Room(
      name: 'Family Tide',
      type: RoomType.family,
      price: 340,
      amenities: {'Wi-Fi', 'Breakfast', 'Pool'},
      subtitle: 'Room for the whole crew',
      details: 'Two connected sleeping areas, kids amenities, and shared pool access.',
    ),
  ];

  List<_Room> get _filtered {
    return _rooms.where((room) {
      final typeOk =
          _selectedType == RoomType.any || room.type == _selectedType;
      final budgetOk = room.price <= _maxBudget;
      final amenitiesOk = _selectedAmenities.every(room.amenities.contains);
      return typeOk && budgetOk && amenitiesOk;
    }).toList();
  }

  String _typeLabel(RoomType type) {
    switch (type) {
      case RoomType.any:
        return 'Any';
      case RoomType.single:
        return 'Single';
      case RoomType.double:
        return 'Double';
      case RoomType.deluxe:
        return 'Deluxe';
      case RoomType.suite:
        return 'Suite';
      case RoomType.family:
        return 'Family';
    }
  }

  IconData _roomIcon(RoomType type) {
    switch (type) {
      case RoomType.any:
        return Icons.hotel;
      case RoomType.single:
        return Icons.person_outline;
      case RoomType.double:
        return Icons.people_outline;
      case RoomType.deluxe:
        return Icons.king_bed_outlined;
      case RoomType.suite:
        return Icons.villa_outlined;
      case RoomType.family:
        return Icons.family_restroom;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filtered;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Find your room',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 6),
        const Text(
          'Filter by type, budget, and facilities — then expand a room for details.',
          style: TextStyle(color: HarborColors.muted),
        ),
        const SizedBox(height: 16),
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
                RadioGroup<RoomType>(
                  groupValue: _selectedType,
                  onChanged: (RoomType? v) {
                    if (v != null) setState(() => _selectedType = v);
                  },
                  child: Column(
                    children: RoomType.values.map((type) {
                      return RadioListTile<RoomType>(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(_typeLabel(type)),
                        value: type,
                        activeColor: HarborColors.sea,
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Max budget: RM ${_maxBudget.round()}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Slider(
                  value: _maxBudget,
                  min: 100,
                  max: 500,
                  divisions: 8,
                  label: 'RM ${_maxBudget.round()}',
                  activeColor: HarborColors.sea,
                  onChanged: (v) => setState(() => _maxBudget = v),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Facilities',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                ..._amenityOptions.map((amenity) {
                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(amenity),
                    value: _selectedAmenities.contains(amenity),
                    activeColor: HarborColors.sea,
                    onChanged: (checked) {
                      setState(() {
                        if (checked == true) {
                          _selectedAmenities.add(amenity);
                        } else {
                          _selectedAmenities.remove(amenity);
                        }
                      });
                    },
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '${rooms.length} room${rooms.length == 1 ? '' : 's'} available',
          style: const TextStyle(color: HarborColors.muted),
        ),
        const SizedBox(height: 8),
        if (rooms.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'No rooms match these filters. Ease the budget or facilities.',
              ),
            ),
          )
        else
          Card(
            clipBehavior: Clip.antiAlias,
            child: ExpansionPanelList(
              expansionCallback: (index, isExpanded) {
                setState(() {
                  if (isExpanded) {
                    _expandedIndexes.add(index);
                  } else {
                    _expandedIndexes.remove(index);
                  }
                });
              },
              children: [
                for (var i = 0; i < rooms.length; i++)
                  ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: _expandedIndexes.contains(i),
                    headerBuilder: (context, isExpanded) {
                      final room = rooms[i];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: HarborColors.foam,
                          child: Icon(
                            _roomIcon(room.type),
                            color: HarborColors.oceanDeep,
                          ),
                        ),
                        title: Text(
                          room.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${_typeLabel(room.type)} · RM ${room.price.round()}\n${room.subtitle}',
                        ),
                        isThreeLine: true,
                      );
                    },
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                colors: [
                                  HarborColors.oceanDeep,
                                  HarborColors.sea,
                                ],
                              ),
                            ),
                            child: const Icon(
                              Icons.hotel_class,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            rooms[i].details,
                            style: const TextStyle(height: 1.4),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Facilities: ${rooms[i].amenities.join(', ')}',
                            style: const TextStyle(
                              color: HarborColors.muted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 24),
      ],
    );
  }
}
