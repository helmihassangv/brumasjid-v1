import 'package:flutter/material.dart';

enum BruNavItem { home, mosques, events, souq, services }

class BruMasjidBottomNav extends StatelessWidget {
  final BruNavItem current;
  final ValueChanged<BruNavItem> onChanged;

  const BruMasjidBottomNav({
    super.key,
    required this.current,
    required this.onChanged,
  });

  BottomNavigationBarItem _item(
    IconData icon,
    String label,
    BruNavItem value,
  ) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      label: label,
    );
  }

  int _indexFromItem(BruNavItem item) {
    switch (item) {
      case BruNavItem.home:
        return 0;
      case BruNavItem.mosques:
        return 1;
      case BruNavItem.events:
        return 2;
      case BruNavItem.souq:
        return 3;
      case BruNavItem.services:
        return 4;
    }
  }

  BruNavItem _itemFromIndex(int index) {
    switch (index) {
      case 0:
        return BruNavItem.home;
      case 1:
        return BruNavItem.mosques;
      case 2:
        return BruNavItem.events;
      case 3:
        return BruNavItem.souq;
      case 4:
      default:
        return BruNavItem.services;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _indexFromItem(current),
      type: BottomNavigationBarType.fixed,
      onTap: (i) => onChanged(_itemFromIndex(i)),
      items: [
        _item(Icons.home_outlined, 'Home', BruNavItem.home),
        _item(Icons.mosque_outlined, 'Mosques & Suraus', BruNavItem.mosques),
        _item(Icons.event_note_outlined, 'Events', BruNavItem.events),
        _item(Icons.favorite_border, 'SOUQ', BruNavItem.souq),
        _item(Icons.work_outline, 'Services', BruNavItem.services),
      ],
    );
  }
}
