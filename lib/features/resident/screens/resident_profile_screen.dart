import 'package:flutter/material.dart';

class ResidentProfileScreen extends StatefulWidget {
  const ResidentProfileScreen({super.key});

  @override
  State<ResidentProfileScreen> createState() =>
      _ResidentProfileScreenState();
}

class _ResidentProfileScreenState
    extends State<ResidentProfileScreen> {
  final List<Map<String, dynamic>> menuItems = [
    {
      'label': 'Settings',
      'icon': Icons.settings,
      'route': '/settings-home',
    },
    {
      'label': 'Family Members',
      'icon': Icons.people,
      'route': '/family-members',
    },
    {
      'label': 'Vehicle Management',
      'icon': Icons.directions_car,
      'route': '/vehicle-management',
    },
    {
      'label': 'Edit Profile',
      'icon': Icons.edit,
      'route': '/edit-profile',
    },
    {
      'label': 'Change Password',
      'icon': Icons.lock,
      'route': '/change-password',
    },
  ];

  void _logout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(16),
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
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.pushNamed(
                  context,
                  '/login',
                );
              },
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFFEF4444),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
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
            color:
            const Color(0xFF6C5CE7),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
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
                      Color(
                          0xFF6C5CE7),
                      Color(
                          0xFF5B4CD4),
                    ],
                  ),
                  borderRadius:
                  BorderRadius.only(
                    bottomLeft:
                    Radius.circular(
                        24),
                    bottomRight:
                    Radius.circular(
                        24),
                  ),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment:
                      Alignment
                          .centerLeft,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(
                              context);
                        },
                        child: const Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [
                            Icon(
                              Icons
                                  .arrow_back,
                              color:
                              Colors.white70,
                              size: 20,
                            ),
                            SizedBox(
                                width: 8),
                            Text(
                              'Back',
                              style:
                              TextStyle(
                                color:
                                Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    Container(
                      width: 96,
                      height: 96,
                      decoration:
                      BoxDecoration(
                        color:
                        Colors.white,
                        borderRadius:
                        BorderRadius.circular(
                            20),
                        boxShadow: const [
                          BoxShadow(
                            color:
                            Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.15,
                            ),
                            blurRadius:
                            12,
                            offset:
                            Offset(
                                0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'M',
                          style:
                          TextStyle(
                            color: Color(
                                0xFF6C5CE7),
                            fontSize: 36,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    const Text(
                      'Mohan Kumar',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Resident',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset:
                const Offset(0, -64),
                child: Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      // Basic Information
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets
                            .all(24),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          border:
                          Border.all(
                            color:
                            const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color.fromRGBO(
                                0,
                                0,
                                0,
                                0.10,
                              ),
                              blurRadius:
                              10,
                              offset:
                              Offset(
                                  0,
                                  4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Basic Information',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                                fontSize:
                                18,
                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),
                            const SizedBox(
                                height:
                                20),
                            _infoTile(
                              icon: Icons
                                  .apartment,
                              title:
                              'Apartment',
                              value:
                              'Green Valley Residency',
                            ),
                            const SizedBox(
                                height:
                                16),
                            _infoTile(
                              icon:
                              Icons.home,
                              title:
                              'Flat',
                              value:
                              'Block A • Flat A101',
                            ),
                            const SizedBox(
                                height:
                                16),
                            _infoTile(
                              icon:
                              Icons.email,
                              title:
                              'Email',
                              value:
                              'mohan@example.com',
                            ),
                            const SizedBox(
                                height:
                                16),
                            _infoTile(
                              icon:
                              Icons.phone,
                              title:
                              'Phone',
                              value:
                              '+91 98765 43210',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      // Emergency Contact
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets
                            .all(24),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          border:
                          Border.all(
                            color:
                            const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color.fromRGBO(
                                0,
                                0,
                                0,
                                0.08,
                              ),
                              blurRadius:
                              8,
                              offset:
                              Offset(
                                  0,
                                  2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: const [
                            Text(
                              'Emergency Contact',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                                fontSize:
                                18,
                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),
                            SizedBox(
                                height:
                                16),
                            Text(
                              'Name',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                12,
                              ),
                            ),
                            SizedBox(
                                height:
                                4),
                            Text(
                              'Priya Kumar',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                              ),
                            ),
                            SizedBox(
                                height:
                                16),
                            Text(
                              'Phone',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                12,
                              ),
                            ),
                            SizedBox(
                                height:
                                4),
                            Text(
                              '+91 98765 43211',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      // Menu
                      Container(
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          border:
                          Border.all(
                            color:
                            const Color(
                                0xFFE5E7EB),
                          ),
                        ),
                        child: Column(
                          children:
                          menuItems
                              .asMap()
                              .entries
                              .map(
                                (entry) {
                              final index =
                                  entry
                                      .key;
                              final item =
                                  entry
                                      .value;

                              return InkWell(
                                onTap:
                                    () {
                                  Navigator.pushNamed(
                                    context,
                                    item[
                                    'route'],
                                  );
                                },
                                child:
                                Container(
                                  padding:
                                  const EdgeInsets.all(
                                      16),
                                  decoration:
                                  BoxDecoration(
                                    border:
                                    index != menuItems.length - 1
                                        ? const Border(
                                      bottom: BorderSide(
                                        color: Color(0xFFE5E7EB),
                                      ),
                                    )
                                        : null,
                                  ),
                                  child:
                                  Row(
                                    children: [
                                      Icon(
                                        item[
                                        'icon'],
                                        color:
                                        const Color(
                                          0xFF6C5CE7,
                                        ),
                                      ),
                                      const SizedBox(
                                          width:
                                          12),
                                      Expanded(
                                        child:
                                        Text(
                                          item[
                                          'label'],
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                              0xFF1F2937,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Icon(
                                        Icons
                                            .chevron_right,
                                        color:
                                        Color(
                                          0xFF9CA3AF,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ).toList(),
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      // Logout Button
                      SizedBox(
                        width:
                        double.infinity,
                        height: 56,
                        child:
                        ElevatedButton.icon(
                          onPressed:
                          _logout,
                          icon:
                          const Icon(
                            Icons.logout,
                            color:
                            Colors.white,
                          ),
                          label:
                          const Text(
                            'Logout',
                            style:
                            TextStyle(
                              color:
                              Colors.white,
                              fontSize:
                              16,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          style:
                          ElevatedButton.styleFrom(
                            elevation:
                            8,
                            backgroundColor:
                            const Color(
                                0xFFEF4444),
                            shadowColor:
                            const Color(
                              0x33EF4444,
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 30),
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