import 'package:flutter/material.dart';

class SentNoticesScreen extends StatefulWidget {
  const SentNoticesScreen({super.key});

  @override
  State<SentNoticesScreen> createState() =>
      _SentNoticesScreenState();
}

class _SentNoticesScreenState
    extends State<SentNoticesScreen> {
  String activeFilter = 'all';

  final Map<String, List<Map<String, dynamic>>> notices = {
    "all": [
      {
        "id": 1,
        "title": "Water Shutdown Notice",
        "createdDate": "Today, 10:30 AM",
        "recipients": 245,
        "priority": "important",
        "status": "published",
        "category": "Water Supply",
      },
      {
        "id": 2,
        "title": "Lift Maintenance - Block A",
        "createdDate": "Yesterday, 3:00 PM",
        "recipients": 48,
        "priority": "normal",
        "status": "published",
        "category": "Maintenance",
      },
      {
        "id": 3,
        "title": "Parking Notice",
        "createdDate": "Jun 7, 2026",
        "recipients": 3,
        "priority": "normal",
        "status": "scheduled",
        "category": "Parking",
      },
      {
        "id": 4,
        "title": "Security Alert",
        "createdDate": "Jun 6, 2026",
        "recipients": 245,
        "priority": "critical",
        "status": "published",
        "category": "Security",
      },
    ],
    "draft": [
      {
        "id": 5,
        "title": "Monthly Maintenance Update",
        "createdDate": "Jun 5, 2026",
        "recipients": 0,
        "priority": "normal",
        "status": "draft",
        "category": "General",
      },
    ],
    "scheduled": [
      {
        "id": 3,
        "title": "Parking Notice",
        "createdDate": "Jun 7, 2026",
        "recipients": 3,
        "priority": "normal",
        "status": "scheduled",
        "category": "Parking",
      },
    ],
    "published": [
      {
        "id": 1,
        "title": "Water Shutdown Notice",
        "createdDate": "Today, 10:30 AM",
        "recipients": 245,
        "priority": "important",
        "status": "published",
        "category": "Water Supply",
      },
      {
        "id": 2,
        "title": "Lift Maintenance - Block A",
        "createdDate": "Yesterday, 3:00 PM",
        "recipients": 48,
        "priority": "normal",
        "status": "published",
        "category": "Maintenance",
      },
      {
        "id": 4,
        "title": "Security Alert",
        "createdDate": "Jun 6, 2026",
        "recipients": 245,
        "priority": "critical",
        "status": "published",
        "category": "Security",
      },
    ],
  };

  Color getPriorityBg(String priority) {
    switch (priority) {
      case 'critical':
        return const Color(0xFFFEE2E2);
      case 'important':
        return const Color(0xFFFEF3C7);
      default:
        return const Color(0xFFEEF2FF);
    }
  }

  Color getPriorityText(String priority) {
    switch (priority) {
      case 'critical':
        return const Color(0xFF991B1B);
      case 'important':
        return const Color(0xFF92400E);
      default:
        return const Color(0xFF5B21B6);
    }
  }

  Color getStatusBg(String status) {
    switch (status) {
      case 'published':
        return const Color(0xFFD1FAE5);
      case 'scheduled':
        return const Color(0xFFFEF3C7);
      case 'draft':
        return const Color(0xFFF3F4F6);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color getStatusText(String status) {
    switch (status) {
      case 'published':
        return const Color(0xFF065F46);
      case 'scheduled':
        return const Color(0xFF92400E);
      case 'draft':
        return const Color(0xFF6B7280);
      default:
        return const Color(0xFF6B7280);
    }
  }

  void handleCopy(Map<String, dynamic> notice) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${notice["title"]} copied',
        ),
      ),
    );
  }

  void handleEdit(Map<String, dynamic> notice) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Edit ${notice["title"]}',
        ),
      ),
    );
  }

  Widget buildFilterChip(String filter) {
    final selected = activeFilter == filter;

    return GestureDetector(
      onTap: () {
        setState(() {
          activeFilter = filter;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF6C5CE7)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: selected
              ? null
              : Border.all(
            color: const Color(0xFFE5E7EB),
          ),
          boxShadow: selected
              ? [
            BoxShadow(
              color: const Color(0xFF6C5CE7)
                  .withOpacity(0.25),
              blurRadius: 8,
            )
          ]
              : null,
        ),
        child: Text(
          '${filter[0].toUpperCase()}${filter.substring(1)}',
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF6B7280),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget buildNoticeCard(
      Map<String, dynamic> notice,
      ) {
    return Container(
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
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius:
                  BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.description,
                  color: Color(0xFF6C5CE7),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            notice["title"],
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize: 16,
                              fontWeight:
                              FontWeight.w600,
                            ),
                          ),
                        ),

                        Container(
                          margin:
                          const EdgeInsets.only(
                              left: 8),
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration:
                          BoxDecoration(
                            color: getStatusBg(
                              notice["status"],
                            ),
                            borderRadius:
                            BorderRadius
                                .circular(8),
                          ),
                          child: Text(
                            '${notice["status"][0].toUpperCase()}${notice["status"].substring(1)}',
                            style: TextStyle(
                              color: getStatusText(
                                notice["status"],
                              ),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      notice["createdDate"],
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Container(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration:
                          BoxDecoration(
                            color: getPriorityBg(
                              notice["priority"],
                            ),
                            borderRadius:
                            BorderRadius
                                .circular(8),
                          ),
                          child: Text(
                            '${notice["priority"][0].toUpperCase()}${notice["priority"].substring(1)}',
                            style: TextStyle(
                              color:
                              getPriorityText(
                                notice["priority"],
                              ),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          '•',
                          style: TextStyle(
                            color: Color(
                                0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          notice["category"],
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6B7280),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.groups,
                          size: 14,
                          color:
                          Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${notice["recipients"]} ${notice["recipients"] == 1 ? "recipient" : "recipients"}',
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6B7280),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child:
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/notice-details',
                    );
                  },
                  icon: const Icon(
                    Icons.bar_chart,
                    size: 18,
                  ),
                  label: const Text(
                    'View Report',
                  ),
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                        0xFFEEF2FF),
                    foregroundColor:
                    const Color(
                        0xFF6C5CE7),
                    elevation: 0,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          10),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              if (notice["status"] ==
                  "draft")
                Container(
                  decoration:
                  BoxDecoration(
                    color: const Color(
                        0xFFD1FAE5),
                    borderRadius:
                    BorderRadius.circular(
                        10),
                  ),
                  child: IconButton(
                    onPressed: () =>
                        handleEdit(
                          notice,
                        ),
                    icon: const Icon(
                      Icons.edit,
                      color: Color(
                          0xFF10B981),
                    ),
                  ),
                ),

              if (notice["status"] ==
                  "published")
                Container(
                  decoration:
                  BoxDecoration(
                    color: const Color(
                        0xFFFEF3C7),
                    borderRadius:
                    BorderRadius.circular(
                        10),
                  ),
                  child: IconButton(
                    onPressed: () =>
                        handleCopy(
                          notice,
                        ),
                    icon: const Icon(
                      Icons.copy,
                      color: Color(
                          0xFFF59E0B),
                    ),
                  ),
                ),

              if (notice["status"] ==
                  "scheduled")
                Container(
                  decoration:
                  BoxDecoration(
                    color: const Color(
                        0xFFEEF2FF),
                    borderRadius:
                    BorderRadius.circular(
                        10),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(
                      Icons.calendar_month,
                      color: Color(
                          0xFF6C5CE7),
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentNotices =
        notices[activeFilter] ?? [];

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 80,
          ),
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
                      'Sent Notices',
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
                      'All your announcements',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset:
                const Offset(0, -12),
                child: Column(
                  children: [
                    Padding(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 24,
                      ),
                      child: SizedBox(
                        height: 44,
                        child: ListView(
                          scrollDirection:
                          Axis.horizontal,
                          children: [
                            buildFilterChip(
                                'all'),
                            const SizedBox(
                                width: 8),
                            buildFilterChip(
                                'draft'),
                            const SizedBox(
                                width: 8),
                            buildFilterChip(
                                'scheduled'),
                            const SizedBox(
                                width: 8),
                            buildFilterChip(
                                'published'),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    Padding(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 24,
                      ),
                      child: Column(
                        children:
                        currentNotices
                            .map(
                              (notice) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    12),
                                child:
                                buildNoticeCard(
                                  notice,
                                ),
                              ),
                        )
                            .toList(),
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