import 'package:flutter/material.dart';

class ManagerBottomNav extends StatelessWidget {
  final int currentIndex;

  const ManagerBottomNav({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFEEF2FF),

      onDestinationSelected: (index) {
        switch (index) {
          case 0:
            if (currentIndex != 0) {
              Navigator.pushReplacementNamed(
                context,
                '/manager-dashboard',
              );
            }
            break;

          case 1:
            if (currentIndex != 1) {
              Navigator.pushReplacementNamed(
                context,
                '/resident-management',
              );
            }
            break;

          case 2:
            if (currentIndex != 2) {
              Navigator.pushReplacementNamed(
                context,
                '/maintenance-dashboard',
              );
            }
            break;

          case 3:
            if (currentIndex != 3) {
              Navigator.pushReplacementNamed(
                context,
                '/communication-center',
              );
            }
            break;

          case 4:
            if (currentIndex != 4) {
              Navigator.pushReplacementNamed(
                context,
                '/manager-profile',
              );
            }
            break;
        }
      },

      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.people_outline),
          selectedIcon: Icon(Icons.people),
          label: 'Residents',
        ),
        NavigationDestination(
          icon: Icon(Icons.build_outlined),
          selectedIcon: Icon(Icons.build),
          label: 'Maintenance',
        ),
        NavigationDestination(
          icon: Icon(Icons.miscellaneous_services_outlined),
          selectedIcon: Icon(Icons.miscellaneous_services),
          label: 'Services',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}