import 'package:flutter/material.dart';

class SettingsHomeScreen extends StatefulWidget {
  const SettingsHomeScreen({super.key});

  @override
  State<SettingsHomeScreen> createState() =>
      _SettingsHomeScreenState();
}

class _SettingsHomeScreenState
    extends State<SettingsHomeScreen> {
  final String userRole = 'apartment-manager';

  List<Map<String, dynamic>> get settingsCategories {
    return [
      {
        'label': 'Account Settings',
        'icon': Icons.person,
        'route': '/account-settings',
      },
      {
        'label': 'Security Settings',
        'icon': Icons.security,
        'route': '/security-settings',
      },
      {
        'label': 'Notification Settings',
        'icon': Icons.notifications,
        'route': '/notification-settings-main',
      },
      {
        'label': 'Privacy Settings',
        'icon': Icons.lock,
        'route': '/privacy-settings',
      },
      {
        'label': 'Language',
        'icon': Icons.language,
        'route': '/language-settings',
      },
      {
        'label': 'Theme',
        'icon': Icons.palette,
        'route': '/theme-settings',
      },
      if (userRole == 'apartment-manager')
        {
          'label': 'Apartment Settings',
          'icon': Icons.apartment,
          'route': '/apartment-settings',
        },
      {
        'label': 'Emergency Contacts',
        'icon': Icons.warning_amber_rounded,
        'route': '/emergency-settings',
      },
      {
        'label': 'Help & Support',
        'icon': Icons.help_outline,
        'route': '/help-support',
      },
      {
        'label': 'About',
        'icon': Icons.info_outline,
        'route': '/about-application',
      },
    ];
  }

  Widget buildSettingsTile({
    required String title,
    required IconData icon,
    required String route,
  }) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          route,
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 20,
                color: const Color(0xFF6C5CE7),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 15,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLogoutTile() {
    return InkWell(
      onTap: () {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/login',
              (route) => false,
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFEF4444),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.logout,
                size: 20,
                color: Color(0xFFEF4444),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Logout',
                style: TextStyle(
                  color: Color(0xFFEF4444),
                  fontSize: 15,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFEF4444),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(bottom: 80),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  12,
                  24,
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end: Alignment
                        .bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color:
                        Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),
                    const SizedBox(
                        height: 8),
                    const Text(
                      'Settings',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(
                        height: 4),
                    const Text(
                      'Manage your preferences',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset:
                const Offset(0, -16),
                child: Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding:
                        const EdgeInsets
                            .all(24),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(
                              16),
                          border:
                          Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors
                                  .black
                                  .withOpacity(
                                  0.08),
                              blurRadius:
                              12,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration:
                              const BoxDecoration(
                                color: Color(
                                    0xFFEEF2FF),
                                shape: BoxShape
                                    .circle,
                              ),
                              child:
                              const Icon(
                                Icons.person,
                                size: 32,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                            ),
                            const SizedBox(
                                width: 16),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [
                                  Text(
                                    'Amit Sharma',
                                    style:
                                    TextStyle(
                                      fontSize:
                                      18,
                                      fontWeight:
                                      FontWeight
                                          .w600,
                                    ),
                                  ),
                                  SizedBox(
                                      height:
                                      4),
                                  Text(
                                    'Resident',
                                    style:
                                    TextStyle(
                                      color: Color(
                                          0xFF6B7280),
                                    ),
                                  ),
                                  SizedBox(
                                      height:
                                      2),
                                  Text(
                                    'Green Valley Residency',
                                    style:
                                    TextStyle(
                                      fontSize:
                                      12,
                                      color: Color(
                                          0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      ...settingsCategories
                          .map(
                            (item) =>
                            Padding(
                              padding:
                              const EdgeInsets.only(
                                  bottom:
                                  8),
                              child:
                              buildSettingsTile(
                                title: item[
                                'label'],
                                icon:
                                item['icon'],
                                route:
                                item['route'],
                              ),
                            ),
                      )
                          .toList(),

                      const SizedBox(
                          height: 8),

                      buildLogoutTile(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}