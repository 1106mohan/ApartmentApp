import 'package:flutter/material.dart';

class ProfileInfoItem {
  final String label;
  final String value;
  final IconData icon;

  const ProfileInfoItem({
    required this.label,
    required this.value,
    required this.icon,
  });
}

class SecurityProfileScreen extends StatefulWidget {
  const SecurityProfileScreen({super.key});

  @override
  State<SecurityProfileScreen> createState() =>
      _SecurityProfileScreenState();
}

class _SecurityProfileScreenState
    extends State<SecurityProfileScreen> {
  final List<ProfileInfoItem> profileItems =
  const [
    ProfileInfoItem(
      label: 'Employee ID',
      value: 'SEC-001',
      icon: Icons.security,
    ),
    ProfileInfoItem(
      label: 'Mobile Number',
      value: '+91 98765 43210',
      icon: Icons.phone,
    ),
    ProfileInfoItem(
      label: 'Assigned Apartment',
      value: 'Green Valley Residency',
      icon: Icons.apartment,
    ),
    ProfileInfoItem(
      label: 'Shift Details',
      value:
      'Morning Shift (6:00 AM - 2:00 PM)',
      icon: Icons.access_time,
    ),
    ProfileInfoItem(
      label: 'Emergency Contact',
      value: '+91 98765 43299',
      icon: Icons.phone,
    ),
  ];

  Widget _buildProfileItem(
      ProfileInfoItem item,
      ) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(
              0xFFEEF2FF,
            ),
            borderRadius:
            BorderRadius.circular(12),
          ),
          child: Icon(
            item.icon,
            size: 20,
            color: const Color(
              0xFF6C5CE7,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                item.label,
                style: const TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.value,
                style: const TextStyle(
                  color:
                  Color(0xFF1F2937),
                  fontSize: 15,
                  fontWeight:
                  FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String title,
    required IconData icon,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onTap,
    Color? borderColor,
  }) {
    return SizedBox(
      width: double.infinity,
      child: borderColor == null
          ? ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(title),
        style:
        ElevatedButton.styleFrom(
          backgroundColor:
          backgroundColor,
          foregroundColor:
          textColor,
          elevation: 8,
          shadowColor:
          backgroundColor
              .withOpacity(0.4),
          padding:
          const EdgeInsets.symmetric(
            vertical: 16,
          ),
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              12,
            ),
          ),
        ),
      )
          : OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(title),
        style:
        OutlinedButton.styleFrom(
          foregroundColor:
          textColor,
          side: BorderSide(
            color: borderColor,
            width: 2,
          ),
          padding:
          const EdgeInsets.symmetric(
            vertical: 16,
          ),
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              12,
            ),
          ),
        ),
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              16,
            ),
          ),
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Logged out successfully',
                    ),
                  ),
                );

                Navigator.pushNamed(
                  context,
                  '/login',
                );
              },
              child: const Text(
                'Logout',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  96,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                  borderRadius:
                  BorderRadius.only(
                    bottomLeft:
                    Radius.circular(24),
                    bottomRight:
                    Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                          context,
                        );
                      },
                      child:
                      const Padding(
                        padding:
                        EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.arrow_back,
                              color: Colors
                                  .white70,
                              size: 20,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Text(
                              'Back',
                              style:
                              TextStyle(
                                color: Colors
                                    .white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const Text(
                      'Security Profile',
                      style:
                      TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      'Guard information',
                      style:
                      TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(
                  0,
                  -64,
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets.all(
                          24,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                            16,
                          ),
                          border:
                          Border.all(
                            color:
                            const Color(
                              0xFFE5E7EB,
                            ),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color(
                                0x14000000,
                              ),
                              blurRadius:
                              12,
                              offset:
                              Offset(
                                0,
                                4,
                              ),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 96,
                              height: 96,
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xFFEEF2FF,
                                ),
                                shape:
                                BoxShape.circle,
                              ),
                              child:
                              const Icon(
                                Icons.person,
                                size: 48,
                                color:
                                Color(
                                  0xFF6C5CE7,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            const Text(
                              'Ramesh Kumar',
                              style:
                              TextStyle(
                                fontSize:
                                22,
                                fontWeight:
                                FontWeight
                                    .w700,
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            const Text(
                              'Security Guard',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 24,
                            ),
                            ...profileItems
                                .map(
                                  (
                                  item,
                                  ) =>
                                  Padding(
                                    padding:
                                    const EdgeInsets.only(
                                      bottom:
                                      16,
                                    ),
                                    child:
                                    _buildProfileItem(
                                      item,
                                    ),
                                  ),
                            )
                                .toList(),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildActionButton(
                        title:
                        'Settings',
                        icon:
                        Icons.settings,
                        backgroundColor:
                        const Color(
                          0xFF6C5CE7,
                        ),
                        textColor:
                        Colors.white,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/settings-home',
                          );
                        },
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      _buildActionButton(
                        title:
                        'Edit Profile',
                        icon:
                        Icons.edit,
                        backgroundColor:
                        Colors.white,
                        textColor:
                        const Color(
                          0xFF6C5CE7,
                        ),
                        borderColor:
                        const Color(
                          0xFF6C5CE7,
                        ),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/account-settings',
                          );
                        },
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      _buildActionButton(
                        title:
                        'Change Password',
                        icon: Icons.key,
                        backgroundColor:
                        Colors.white,
                        textColor:
                        const Color(
                          0xFFF59E0B,
                        ),
                        borderColor:
                        const Color(
                          0xFFF59E0B,
                        ),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/change-password',
                          );
                        },
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      _buildActionButton(
                        title:
                        'Logout',
                        icon:
                        Icons.logout,
                        backgroundColor:
                        Colors.white,
                        textColor:
                        const Color(
                          0xFFEF4444,
                        ),
                        borderColor:
                        const Color(
                          0xFFEF4444,
                        ),
                        onTap: _logout,
                      ),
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