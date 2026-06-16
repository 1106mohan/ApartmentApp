import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = [

      {
        'id': 'apartment-manager',
        'title': 'Apartment Manager',
        'description': 'Manage apartment operations',
        'icon': Icons.apartment,
        'color': const Color(0xFF6C5CE7),
      },
      {
        'id': 'resident',
        'title': 'Resident',
        'description': 'Access resident services',
        'icon': Icons.person,
        'color': const Color(0xFF10B981),
      },
      {
        'id': 'security',
        'title': 'Security',
        'description': 'Security and monitoring',
        'icon': Icons.shield,
        'color': const Color(0xFFF59E0B),
      },
      {
        'id': 'vendor',
        'title': 'Vendor',
        'description': 'Service provider access',
        'icon': Icons.store,
        'color': const Color(0xFF8B5CF6),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Select Role",
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Your Role",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Choose your role to access the appropriate dashboard",
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: roles.length,
                itemBuilder: (context, index) {
                  final role = roles[index];

                  return Padding(
                    padding:
                    const EdgeInsets.only(bottom: 14),
                    child: InkWell(
                      borderRadius:
                      BorderRadius.circular(22),
                      onTap: () {
                        switch (role['id']) {
                          case 'super-admin':
                            Navigator.pushNamed(
                                context,
                                '/admin-dashboard');
                            break;

                          case 'apartment-manager':
                            Navigator.pushNamed(
                                context,
                                '/manager-dashboard');
                            break;

                          case 'resident':
                            Navigator.pushNamed(
                                context,
                                '/resident-dashboard');
                            break;

                          case 'security':
                            Navigator.pushNamed(
                              context,
                              '/security-dashboard',
                            );
                            break;

                          case 'vendor':
                            Navigator.pushNamed(
                              context,
                              '/vendor-dashboard',
                            );
                            break;
                        }
                      },
                      child: Container(
                        padding:
                        const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(22),
                          border: Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withOpacity(0.04),
                              blurRadius: 12,
                              offset: const Offset(
                                  0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [

                            Container(
                              width: 64,
                              height: 64,
                              decoration:
                              BoxDecoration(
                                color: (role['color']
                                as Color)
                                    .withOpacity(0.12),
                                borderRadius:
                                BorderRadius
                                    .circular(18),
                              ),
                              child: Icon(
                                role['icon']
                                as IconData,
                                color:
                                role['color']
                                as Color,
                                size: 32,
                              ),
                            ),

                            const SizedBox(width: 16),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [
                                  Text(
                                    role['title']
                                    as String,
                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight
                                          .bold,
                                      fontSize: 17,
                                      color: Color(
                                          0xFF1F2937),
                                    ),
                                  ),
                                  const SizedBox(
                                      height: 4),
                                  Text(
                                    role['description']
                                    as String,
                                    style:
                                    const TextStyle(
                                      color: Color(
                                          0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                              color:
                              Color(0xFF6C5CE7),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFC4B5FD),
                ),
              ),
              child: const Text(
                "Your role determines the features and access you have in ApartmentHub",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6C5CE7),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}