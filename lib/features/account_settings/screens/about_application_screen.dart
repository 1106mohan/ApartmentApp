import 'package:flutter/material.dart';

class AboutApplicationScreen extends StatefulWidget {
  const AboutApplicationScreen({super.key});

  @override
  State<AboutApplicationScreen> createState() =>
      _AboutApplicationScreenState();
}

class _AboutApplicationScreenState
    extends State<AboutApplicationScreen> {
  final List<Map<String, String>> appInfo = [
    {
      "label": "Version",
      "value": "2.5.1",
    },
    {
      "label": "Build Number",
      "value": "20260608",
    },
    {
      "label": "Release Date",
      "value": "June 1, 2026",
    },
    {
      "label": "Developer",
      "value": "ApartmentHub Technologies",
    },
  ];

  final List<Map<String, dynamic>> legalLinks = [
    {
      "id": "terms",
      "title": "Terms & Conditions",
      "icon": Icons.description_outlined,
    },
    {
      "id": "privacy",
      "title": "Privacy Policy",
      "icon": Icons.shield_outlined,
    },
    {
      "id": "licenses",
      "title": "Open Source Licenses",
      "icon": Icons.workspace_premium_outlined,
    },
  ];

  void handleLinkClick(String linkId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Opening $linkId...',
        ),
      ),
    );
  }

  Widget buildInfoRow({
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLegalTile({
    required String id,
    required String title,
    required IconData icon,
  }) {
    return InkWell(
      onTap: () {
        handleLinkClick(id);
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FD),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 18,
                color: const Color(0xFF6C5CE7),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 14,
                ),
              ),
            ),
            const Icon(
              Icons.open_in_new,
              size: 18,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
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
          const EdgeInsets.only(bottom: 40),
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
                  CrossAxisAlignment.start,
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
                    const SizedBox(height: 8),
                    const Text(
                      'About',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Application information',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(
                          24),
                      decoration:
                      BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius
                            .circular(
                            16),
                        border:
                        Border.all(
                          color:
                          const Color(
                              0xFFE5E7EB),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFEEF2FF),
                              borderRadius:
                              BorderRadius.circular(
                                  20),
                            ),
                            child:
                            const Icon(
                              Icons.info_outline,
                              size: 40,
                              color: Color(
                                  0xFF6C5CE7),
                            ),
                          ),
                          const SizedBox(
                              height: 16),
                          const Text(
                            'ApartmentHub',
                            style:
                            TextStyle(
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
                            'Apartment Management System',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildCard(
                      title:
                      'App Information',
                      child: Column(
                        children: appInfo
                            .map(
                              (info) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    8),
                                child:
                                buildInfoRow(
                                  label:
                                  info[
                                  'label']!,
                                  value:
                                  info[
                                  'value']!,
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildCard(
                      title: 'Legal',
                      child: Column(
                        children:
                        legalLinks
                            .map(
                              (link) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    8),
                                child:
                                buildLegalTile(
                                  id: link[
                                  'id'],
                                  title: link[
                                  'title'],
                                  icon: link[
                                  'icon'],
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildCard(
                      title:
                      'About ApartmentHub',
                      child: const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            'ApartmentHub is a comprehensive apartment management solution designed to streamline community operations, enhance resident experience, and improve communication between residents, management, and service providers.',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              height:
                              1.6,
                            ),
                          ),
                          SizedBox(
                              height:
                              12),
                          Text(
                            'Our mission is to make apartment living hassle-free by providing a single platform for all your community needs.',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              height:
                              1.6,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(
                          16),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFFEEF2FF),
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Need Help?',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontSize:
                              16,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          const Text(
                            'Visit our Help & Support section for FAQs, user guides, and to contact our support team.',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 10),
                          TextButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Opening Website...',
                                  ),
                                ),
                              );
                            },
                            icon:
                            const Icon(
                              Icons.open_in_new,
                              size: 18,
                            ),
                            label:
                            const Text(
                              'Visit Website',
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      '© 2026 ApartmentHub Technologies',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'All rights reserved',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}