import 'package:flutter/material.dart';

class VendorProfileScreen extends StatelessWidget {
  const VendorProfileScreen({super.key});

  Widget buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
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
            color: const Color(0xFF6C5CE7),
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
                label,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
          (route) => false,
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
          const EdgeInsets.only(
            bottom: 30,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  40,
                  24,
                  100,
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
                  borderRadius:
                  BorderRadius.only(
                    bottomLeft:
                    Radius.circular(
                        30),
                    bottomRight:
                    Radius.circular(
                        30),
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
                        Colors.white,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Vendor Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Your professional details',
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
                const Offset(0, -70),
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
                            24),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              20),
                          border:
                          Border.all(
                            color:
                            const Color(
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
                              offset:
                              const Offset(
                                  0,
                                  3),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 96,
                              height: 96,
                              decoration:
                              const BoxDecoration(
                                color: Color(
                                    0xFFEEF2FF),
                                shape:
                                BoxShape.circle,
                              ),
                              child:
                              const Icon(
                                Icons.person,
                                size: 48,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                            ),

                            const SizedBox(
                                height: 16),

                            const Text(
                              'Ravi Kumar',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF1F2937),
                                fontSize:
                                22,
                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),

                            const SizedBox(
                                height: 4),

                            const Text(
                              'Vendor ID: VEN-001',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF6B7280),
                                fontSize:
                                13,
                              ),
                            ),

                            const SizedBox(
                                height: 24),

                            buildInfoTile(
                              icon:
                              Icons.business,
                              label:
                              'Business Name',
                              value:
                              'Ravi Plumbing Services',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.build,
                              label:
                              'Vendor Type',
                              value:
                              'Plumber',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.schedule,
                              label:
                              'Experience',
                              value:
                              '10 Years',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.phone,
                              label:
                              'Mobile Number',
                              value:
                              '+91 98765 43210',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.email,
                              label:
                              'Email',
                              value:
                              'ravi.plumbing@email.com',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.location_on,
                              label:
                              'Address',
                              value:
                              'Mumbai, Maharashtra',
                            ),

                            const SizedBox(
                                height: 16),

                            buildInfoTile(
                              icon:
                              Icons.map,
                              label:
                              'Service Areas',
                              value:
                              'Andheri, Bandra, Juhu, Versova',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/settings-home',
                            );
                          },
                          icon:
                          const Icon(
                            Icons.settings,
                          ),
                          label:
                          const Text(
                            'Settings',
                          ),
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(
                                0xFF6C5CE7),
                            foregroundColor:
                            Colors.white,
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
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
                          height: 12),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/account-settings',
                            );
                          },
                          icon:
                          const Icon(
                            Icons.edit,
                          ),
                          label:
                          const Text(
                            'Edit Profile',
                          ),
                          style:
                          OutlinedButton.styleFrom(
                            foregroundColor:
                            const Color(
                                0xFF6C5CE7),
                            side:
                            const BorderSide(
                              color: Color(
                                  0xFF6C5CE7),
                              width: 2,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/change-password',
                            );
                          },
                          icon:
                          const Icon(
                            Icons.key,
                          ),
                          label:
                          const Text(
                            'Change Password',
                          ),
                          style:
                          OutlinedButton.styleFrom(
                            foregroundColor:
                            const Color(
                                0xFFF59E0B),
                            side:
                            const BorderSide(
                              color: Color(
                                  0xFFF59E0B),
                              width: 2,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        OutlinedButton.icon(
                          onPressed: () {
                            logout(
                                context);
                          },
                          icon:
                          const Icon(
                            Icons.logout,
                          ),
                          label:
                          const Text(
                            'Logout',
                          ),
                          style:
                          OutlinedButton.styleFrom(
                            foregroundColor:
                            const Color(
                                0xFFEF4444),
                            side:
                            const BorderSide(
                              color: Color(
                                  0xFFEF4444),
                              width: 2,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
                            ),
                          ),
                        ),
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