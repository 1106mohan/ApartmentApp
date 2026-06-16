import 'package:flutter/material.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() =>
      _HelpSupportScreenState();
}

class _HelpSupportScreenState
    extends State<HelpSupportScreen> {
  final List<Map<String, dynamic>> supportOptions = [
    {
      "id": "faq",
      "title": "FAQs",
      "description":
      "Frequently asked questions",
      "icon": Icons.help_outline,
      "bgColor": Color(0xFFEEF2FF),
      "iconColor": Color(0xFF6C5CE7),
    },
    {
      "id": "raise-ticket",
      "title": "Raise a Ticket",
      "description":
      "Report an issue or request help",
      "icon": Icons.message_outlined,
      "bgColor": Color(0xFFFEF3C7),
      "iconColor": Color(0xFFF59E0B),
    },
    {
      "id": "user-guide",
      "title": "User Guide",
      "description":
      "Step-by-step instructions",
      "icon": Icons.description_outlined,
      "bgColor": Color(0xFFDBEAFE),
      "iconColor": Color(0xFF3B82F6),
    },
    {
      "id": "video-tutorials",
      "title": "Video Tutorials",
      "description":
      "Watch how-to videos",
      "icon": Icons.play_circle_outline,
      "bgColor": Color(0xFFFEE2E2),
      "iconColor": Color(0xFFEF4444),
    },
  ];

  void handleOptionClick(
      String optionId) {
    if (optionId ==
        'raise-ticket') {
      Navigator.pushNamed(
        context,
        '/support-ticket',
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            '$optionId coming soon',
          ),
        ),
      );
    }
  }

  Widget buildSupportOption(
      Map<String, dynamic> option) {
    return InkWell(
      onTap: () {
        handleOptionClick(
          option['id'],
        );
      },
      borderRadius:
      BorderRadius.circular(12),
      child: Container(
        padding:
        const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
          const Color(0xFFF8F9FD),
          borderRadius:
          BorderRadius.circular(
              12),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration:
              BoxDecoration(
                color:
                option['bgColor'],
                borderRadius:
                BorderRadius
                    .circular(
                    12),
              ),
              child: Icon(
                option['icon'],
                color:
                option['iconColor'],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    option['title'],
                    style:
                    const TextStyle(
                      fontSize: 15,
                      fontWeight:
                      FontWeight
                          .w600,
                      color: Color(
                          0xFF1F2937),
                    ),
                  ),
                  const SizedBox(
                      height: 2),
                  Text(
                    option[
                    'description'],
                    style:
                    const TextStyle(
                      color: Color(
                          0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color:
              Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:
        const Color(0xFFF8F9FD),
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration:
            BoxDecoration(
              color:
              const Color(0xFFEEF2FF),
              borderRadius:
              BorderRadius
                  .circular(10),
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
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  title,
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF1F2937),
                    fontSize: 14,
                  ),
                ),
                Text(
                  subtitle,
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            16),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),
            blurRadius: 8,
            offset:
            const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
            const TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.w600,
              color:
              Color(0xFF1F2937),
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
        child:
        SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 40,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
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
                    Alignment
                        .topLeft,
                    end: Alignment
                        .bottomRight,
                    colors: [
                      Color(
                          0xFF6C5CE7),
                      Color(
                          0xFF5B4CD4),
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
                        Icons
                            .arrow_back,
                        color: Colors
                            .white70,
                      ),
                      label:
                      const Text(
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
                      'Help & Support',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                        height: 4),
                    const Text(
                      "We're here to help you",
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets
                    .all(24),
                child: Column(
                  children: [
                    buildCard(
                      title:
                      'How can we help?',
                      child: Column(
                        children:
                        supportOptions
                            .map(
                              (e) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    10),
                                child:
                                buildSupportOption(
                                  e,
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Contact Us',
                      child: Column(
                        children: [
                          buildContactCard(
                            icon: Icons
                                .email_outlined,
                            title:
                            'Email Support',
                            subtitle:
                            'support@apartmenthub.com',
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildContactCard(
                            icon: Icons
                                .phone_outlined,
                            title:
                            'Phone Support',
                            subtitle:
                            '+91 80 1234 5678',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets
                          .all(16),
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
                      child: const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            'Support Hours',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          SizedBox(
                              height: 8),
                          Text(
                            'Monday - Saturday: 9:00 AM - 6:00 PM',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          SizedBox(
                              height: 4),
                          Text(
                            'Sunday: Closed',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                        ],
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