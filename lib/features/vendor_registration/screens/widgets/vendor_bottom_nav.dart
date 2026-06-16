import 'package:flutter/material.dart';

class VendorBottomNav extends StatelessWidget {
  final int currentIndex;

  const VendorBottomNav({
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
            Navigator.pushReplacementNamed(
              context,
              '/vendor-dashboard',
            );
            break;

          case 1:
            Navigator.pushReplacementNamed(
              context,
              '/service-requests',
            );
            break;

          case 2:
            Navigator.pushReplacementNamed(
              context,
              '/active-jobs',
            );
            break;

          case 3:
            Navigator.pushReplacementNamed(
              context,
              '/earnings-dashboard',
            );
            break;

          case 4:
            Navigator.pushReplacementNamed(
              context,
              '/vendor-profile',
            );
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
          icon: Icon(Icons.description_outlined),
          selectedIcon: Icon(Icons.description),
          label: 'Requests',
        ),

        NavigationDestination(
          icon: Icon(Icons.work_outline),
          selectedIcon: Icon(Icons.work),
          label: 'Jobs',
        ),

        NavigationDestination(
          icon:
          Icon(Icons.attach_money_outlined),
          selectedIcon:
          Icon(Icons.attach_money),
          label: 'Earnings',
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