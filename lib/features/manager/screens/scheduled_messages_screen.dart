import 'package:flutter/material.dart';

class ScheduledMessagesScreen extends StatefulWidget {
  const ScheduledMessagesScreen({super.key});

  @override
  State<ScheduledMessagesScreen> createState() =>
      _ScheduledMessagesScreenState();
}

class _ScheduledMessagesScreenState
    extends State<ScheduledMessagesScreen> {
  final List<Map<String, dynamic>> scheduledMessages = [
    {
      "id": 1,
      "title": "Monthly Maintenance Due",
      "date": "Jun 10, 2026",
      "time": "9:00 AM",
      "targetAudience": "All Residents",
      "recipients": 245,
      "category": "Maintenance",
      "priority": "normal",
    },
    {
      "id": 2,
      "title": "Parking Notice",
      "date": "Jun 12, 2026",
      "time": "10:00 AM",
      "targetAudience": "Block A",
      "recipients": 48,
      "category": "Parking",
      "priority": "normal",
    },
    {
      "id": 3,
      "title": "Festival Celebration Invite",
      "date": "Jun 15, 2026",
      "time": "8:00 AM",
      "targetAudience": "All Residents",
      "recipients": 245,
      "category": "Event",
      "priority": "normal",
    },
    {
      "id": 4,
      "title": "Lift Maintenance Schedule",
      "date": "Jun 18, 2026",
      "time": "7:00 AM",
      "targetAudience": "Block B & C",
      "recipients": 96,
      "category": "Maintenance",
      "priority": "important",
    },
  ];

  void handleEdit(Map<String, dynamic> message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Edit: ${message["title"]}',
        ),
      ),
    );
  }

  Future<void> handleCancel(
      Map<String, dynamic> message,
      ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Cancel Message'),
          content: Text(
            'Cancel scheduled message: ${message["title"]}?',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, false),
              child: const Text('No'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pop(context, true),
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Message cancelled'),
        ),
      );
    }
  }

  Future<void> handleSendNow(
      Map<String, dynamic> message,
      ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Send Now'),
          content: Text(
            'Send "${message["title"]}" immediately?',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, false),
              child: const Text('No'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pop(context, true),
              child: const Text('Send'),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Message sent successfully!',
          ),
        ),
      );
    }
  }

  Color getPriorityBackground(
      String priority,
      ) {
    switch (priority) {
      case 'important':
        return const Color(0xFFFEF3C7);
      default:
        return const Color(0xFFEEF2FF);
    }
  }

  Color getPriorityTextColor(
      String priority,
      ) {
    switch (priority) {
      case 'important':
        return const Color(0xFF92400E);
      default:
        return const Color(0xFF5B21B6);
    }
  }

  String getDaysUntil(String dateString) {
    try {
      final targetDate =
      DateTime.parse('2026-${_convertDate(dateString)}');
      final today = DateTime.now();

      final difference =
          targetDate.difference(today).inDays;

      if (difference == 0) {
        return 'Today';
      }

      if (difference == 1) {
        return 'Tomorrow';
      }

      if (difference < 7) {
        return 'In $difference days';
      }

      return dateString;
    } catch (_) {
      return dateString;
    }
  }

  String _convertDate(String date) {
    final parts = date.split(' ');
    final month = parts[0];
    final day =
    parts[1].replaceAll(',', '');

    final months = {
      'Jan': '01',
      'Feb': '02',
      'Mar': '03',
      'Apr': '04',
      'May': '05',
      'Jun': '06',
      'Jul': '07',
      'Aug': '08',
      'Sep': '09',
      'Oct': '10',
      'Nov': '11',
      'Dec': '12',
    };

    return '${months[month]}-${day.padLeft(2, '0')}';
  }

  Widget buildMessageCard(
      Map<String, dynamic> message,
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
                  Icons.description_outlined,
                  color: Color(0xFF6C5CE7),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      message["title"],
                      style:
                      const TextStyle(
                        color:
                        Color(0xFF1F2937),
                        fontSize: 16,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Container(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration:
                          BoxDecoration(
                            color:
                            getPriorityBackground(
                              message[
                              "priority"],
                            ),
                            borderRadius:
                            BorderRadius
                                .circular(
                                8),
                          ),
                          child: Text(
                            '${message["priority"][0].toUpperCase()}${message["priority"].substring(1)}',
                            style:
                            TextStyle(
                              color:
                              getPriorityTextColor(
                                message[
                                "priority"],
                              ),
                              fontSize:
                              11,
                            ),
                          ),
                        ),
                        const SizedBox(
                            width: 8),
                        const Text(
                          '•',
                          style:
                          TextStyle(
                            color: Color(
                                0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(
                            width: 8),
                        Text(
                          message[
                          "category"],
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6B7280),
                            fontSize:
                            12,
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

          Container(
            padding:
            const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(
                  0xFFF8F9FD),
              borderRadius:
              BorderRadius.circular(
                  12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      size: 16,
                      color:
                      Color(0xFF6C5CE7),
                    ),
                    const SizedBox(
                        width: 6),
                    Text(
                      message["date"],
                    ),
                    const SizedBox(
                        width: 8),
                    const Text('•'),
                    const SizedBox(
                        width: 8),
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color:
                      Color(0xFF6C5CE7),
                    ),
                    const SizedBox(
                        width: 6),
                    Text(
                      message["time"],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.groups,
                      size: 16,
                      color:
                      Color(0xFF6C5CE7),
                    ),
                    const SizedBox(
                        width: 6),
                    Expanded(
                      child: Text(
                        '${message["recipients"]} • ${message["targetAudience"]}',
                        style:
                        const TextStyle(
                          color: Color(
                              0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Align(
            alignment:
            Alignment.centerLeft,
            child: Text(
              getDaysUntil(
                message["date"],
              ),
              style:
              const TextStyle(
                color:
                Color(0xFF6C5CE7),
                fontSize: 14,
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child:
                ElevatedButton.icon(
                  onPressed: () =>
                      handleSendNow(
                        message,
                      ),
                  icon: const Icon(
                    Icons.send,
                    size: 18,
                  ),
                  label:
                  const Text(
                    'Send Now',
                  ),
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                        0xFFD1FAE5),
                    foregroundColor:
                    const Color(
                        0xFF10B981),
                    elevation: 0,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                decoration:
                BoxDecoration(
                  color: const Color(
                      0xFFEEF2FF),
                  borderRadius:
                  BorderRadius.circular(
                      8),
                ),
                child: IconButton(
                  onPressed: () =>
                      handleEdit(
                        message,
                      ),
                  icon: const Icon(
                    Icons.edit,
                    color: Color(
                        0xFF6C5CE7),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                decoration:
                BoxDecoration(
                  color: const Color(
                      0xFFFEE2E2),
                  borderRadius:
                  BorderRadius.circular(
                      8),
                ),
                child: IconButton(
                  onPressed: () =>
                      handleCancel(
                        message,
                      ),
                  icon: const Icon(
                    Icons.cancel,
                    color: Color(
                        0xFFEF4444),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFFEEF2FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calendar_month,
              size: 40,
              color: Color(0xFF6C5CE7),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No Scheduled Messages',
          ),
          const SizedBox(height: 8),
          const Text(
            'Create announcements and schedule them for later',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/create-announcement',
              );
            },
            child: const Text(
              'Create Announcement',
            ),
          ),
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
                      'Scheduled Messages',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                        height: 4),
                    Text(
                      '${scheduledMessages.length} upcoming messages',
                      style:
                      const TextStyle(
                        color: Colors
                            .white70,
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
                      child: Container(
                        padding:
                        const EdgeInsets
                            .all(20),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(
                              12),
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
                              10,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [
                                const Text(
                                  'Total Scheduled',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(0xFF6B7280),
                                    fontSize:
                                    13,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    4),
                                Text(
                                  '${scheduledMessages.length}',
                                  style:
                                  const TextStyle(
                                    color:
                                    Color(0xFF6C5CE7),
                                    fontSize:
                                    28,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 64,
                              height: 64,
                              decoration:
                              const BoxDecoration(
                                color:
                                Color(0xFFEEF2FF),
                                shape: BoxShape
                                    .circle,
                              ),
                              child:
                              const Icon(
                                Icons
                                    .calendar_month,
                                color: Color(
                                    0xFF6C5CE7),
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    if (scheduledMessages
                        .isNotEmpty)
                      Padding(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal:
                          24,
                        ),
                        child: Column(
                          children:
                          scheduledMessages
                              .map(
                                (message) =>
                                Padding(
                                  padding:
                                  const EdgeInsets.only(
                                      bottom:
                                      12),
                                  child:
                                  buildMessageCard(
                                    message,
                                  ),
                                ),
                          )
                              .toList(),
                        ),
                      )
                    else
                      buildEmptyState(),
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