import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatelessWidget {
  final String activeTab;
  final ValueChanged<String> onTabChange;

  const BottomNavigationWidget({
    super.key,
    required this.activeTab,
    required this.onTabChange,
  });

  static const List<Map<String, dynamic>> navItems = [
    {
      'id': 'home',
      'label': 'Home',
      'icon': Icons.home_outlined,
    },
    {
      'id': 'services',
      'label': 'Services',
      'icon': Icons.handyman_outlined,
    },
    {
      'id': 'events',
      'label': 'Events',
      'icon': Icons.calendar_month_outlined,
    },
    {
      'id': 'notices',
      'label': 'Notices',
      'icon': Icons.notifications_outlined,
    },
    {
      'id': 'profile',
      'label': 'Profile',
      'icon': Icons.person_outline,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 480,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: const Color(0xFFE5E7EB),
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.12),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          child: Row(
            children: navItems.map((item) {
              final bool isActive =
                  activeTab == item['id'];

              return Expanded(
                child: InkWell(
                  borderRadius:
                  BorderRadius.circular(12),
                  onTap: () {
                    onTabChange(item['id']);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFFEEF2FF)
                          : Colors.transparent,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item['icon'],
                          size: 24,
                          color: isActive
                              ? const Color(0xFF6C5CE7)
                              : const Color(0xFF9CA3AF),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['label'],
                          style: TextStyle(
                            fontSize: 12,
                            color: isActive
                                ? const Color(0xFF6C5CE7)
                                : const Color(0xFF9CA3AF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}