import 'package:flutter/material.dart';

class BottomNavItem {
  final String id;
  final String label;
  final IconData icon;

  const BottomNavItem({
    required this.id,
    required this.label,
    required this.icon,
  });
}

class SecurityBottomNavigation extends StatelessWidget {
  final String activeTab;
  final Function(String) onTabChange;

  const SecurityBottomNavigation({
    super.key,
    required this.activeTab,
    required this.onTabChange,
  });

  static const List<BottomNavItem> tabs = [
    BottomNavItem(
      id: 'home',
      label: 'Home',
      icon: Icons.home_outlined,
    ),
    BottomNavItem(
      id: 'visitors',
      label: 'Visitors',
      icon: Icons.group_outlined,
    ),
    BottomNavItem(
      id: 'history',
      label: 'History',
      icon: Icons.access_time_outlined,
    ),
    BottomNavItem(
      id: 'profile',
      label: 'Profile',
      icon: Icons.person_outline,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE5E7EB),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 8,
          ),
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceAround,
            children: tabs.map((tab) {
              final bool isActive =
                  activeTab == tab.id;

              return InkWell(
                borderRadius:
                BorderRadius.circular(12),
                onTap: () {
                  onTabChange(tab.id);
                },
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Column(
                    mainAxisSize:
                    MainAxisSize.min,
                    children: [
                      Icon(
                        tab.icon,
                        size: 24,
                        color: isActive
                            ? const Color(
                          0xFF6C5CE7,
                        )
                            : const Color(
                          0xFF9CA3AF,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        tab.label,
                        style: TextStyle(
                          fontSize: 12,
                          color: isActive
                              ? const Color(
                            0xFF6C5CE7,
                          )
                              : const Color(
                            0xFF9CA3AF,
                          ),
                        ),
                      ),
                    ],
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