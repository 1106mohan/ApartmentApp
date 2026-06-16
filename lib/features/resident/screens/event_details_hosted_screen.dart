import 'package:flutter/material.dart';

class EventDetailsHostedScreen extends StatefulWidget {
  const EventDetailsHostedScreen({super.key});

  @override
  State<EventDetailsHostedScreen> createState() =>
      _EventDetailsHostedScreenState();
}

class _EventDetailsHostedScreenState
    extends State<EventDetailsHostedScreen> {
  void _sendReminder() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Reminder sent to pending invitees',
        ),
      ),
    );
  }

  Future<void> _cancelEvent() async {
    final bool? confirmed =
    await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Cancel Event',
          ),
          content: const Text(
            'Are you sure you want to cancel this event?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'No',
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Yes',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Event cancelled',
          ),
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? event =
    ModalRoute.of(context)
        ?.settings
        .arguments
    as Map<String, dynamic>?;

    final String eventName =
        event?['name'] ?? 'Birthday Party';

    final String eventDate =
        event?['date'] ??
            '25 Dec 2025';

    final String eventTime =
        event?['time'] ??
            '06:00 PM';

    final int invited =
        event?['invited'] ?? 10;

    final int accepted =
        event?['accepted'] ?? 6;

    final int pending =
        event?['pending'] ?? 3;

    final int declined =
        event?['declined'] ?? 1;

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
                    end: Alignment
                        .bottomRight,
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
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize
                            .min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white70,
                            size: 20,
                          ),
                          SizedBox(
                              width: 8),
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
                    const SizedBox(
                        height: 24),
                    const Text(
                      'Event Details',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                    const SizedBox(
                        height: 8),
                    Text(
                      eventName,
                      style:
                      const TextStyle(
                        color: Colors
                            .white70,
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
                      // Event Information
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets
                            .all(24),
                        decoration:
                        BoxDecoration(
                          color: Colors
                              .white,
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          border:
                          Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color.fromRGBO(
                                  0,
                                  0,
                                  0,
                                  0.08),
                              blurRadius:
                              12,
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
                              'Event Information',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF1F2937),
                                fontSize:
                                20,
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
                                  .calendar_month,
                              title:
                              'Date',
                              value:
                              eventDate,
                            ),

                            const SizedBox(
                                height:
                                16),

                            _infoTile(
                              icon: Icons
                                  .access_time,
                              title:
                              'Time',
                              value:
                              eventTime,
                            ),

                            const SizedBox(
                                height:
                                16),

                            _infoTile(
                              icon: Icons
                                  .location_on,
                              title:
                              'Venue',
                              value:
                              'Flat A101',
                            ),

                            const SizedBox(
                                height:
                                16),

                            const Text(
                              'Description',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF6B7280),
                                fontSize:
                                13,
                              ),
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            Text(
                              event?[
                              'description'] ??
                                  'Join us for a wonderful birthday celebration with food, music, and lots of fun!',
                              style:
                              const TextStyle(
                                color: Color(
                                    0xFF1F2937),
                                fontSize:
                                14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      // Invitation Summary
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets
                            .all(24),
                        decoration:
                        BoxDecoration(
                          color: Colors
                              .white,
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          border:
                          Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color.fromRGBO(
                                  0,
                                  0,
                                  0,
                                  0.08),
                              blurRadius:
                              12,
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
                              'Invitation Summary',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF1F2937),
                                fontSize:
                                20,
                                fontWeight:
                                FontWeight
                                    .w600,
                              ),
                            ),
                            const SizedBox(
                                height:
                                16),

                            GridView.count(
                              shrinkWrap:
                              true,
                              physics:
                              const NeverScrollableScrollPhysics(),
                              crossAxisCount:
                              2,
                              crossAxisSpacing:
                              12,
                              mainAxisSpacing:
                              12,
                              childAspectRatio:
                              1.3,
                              children: [
                                _summaryCard(
                                  icon: Icons
                                      .groups,
                                  iconColor:
                                  const Color(
                                      0xFF6C5CE7),
                                  background:
                                  const Color(
                                      0xFFF8F9FD),
                                  value:
                                  invited
                                      .toString(),
                                  label:
                                  'Invited',
                                  valueColor:
                                  const Color(
                                      0xFF1F2937),
                                  labelColor:
                                  const Color(
                                      0xFF6B7280),
                                ),
                                _summaryCard(
                                  icon: Icons
                                      .check_circle,
                                  iconColor:
                                  const Color(
                                      0xFF10B981),
                                  background:
                                  const Color(
                                      0xFFD1FAE5),
                                  value:
                                  accepted
                                      .toString(),
                                  label:
                                  'Accepted',
                                  valueColor:
                                  const Color(
                                      0xFF10B981),
                                  labelColor:
                                  const Color(
                                      0xFF065F46),
                                ),
                                _summaryCard(
                                  icon: Icons
                                      .warning_amber_rounded,
                                  iconColor:
                                  const Color(
                                      0xFFF59E0B),
                                  background:
                                  const Color(
                                      0xFFFEF3C7),
                                  value:
                                  pending
                                      .toString(),
                                  label:
                                  'Pending',
                                  valueColor:
                                  const Color(
                                      0xFFF59E0B),
                                  labelColor:
                                  const Color(
                                      0xFF92400E),
                                ),
                                _summaryCard(
                                  icon: Icons
                                      .cancel,
                                  iconColor:
                                  const Color(
                                      0xFFEF4444),
                                  background:
                                  const Color(
                                      0xFFFEE2E2),
                                  value:
                                  declined
                                      .toString(),
                                  label:
                                  'Declined',
                                  valueColor:
                                  const Color(
                                      0xFFEF4444),
                                  labelColor:
                                  const Color(
                                      0xFF991B1B),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      // Actions
                      ElevatedButton.icon(
                        onPressed:
                        _sendReminder,
                        icon: const Icon(
                          Icons
                              .notifications,
                          color: Colors
                              .white,
                        ),
                        label: const Text(
                          'Send Reminder',
                          style:
                          TextStyle(
                            color: Colors
                                .white,
                          ),
                        ),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF6C5CE7),
                          minimumSize:
                          const Size(
                              double
                                  .infinity,
                              56),
                          elevation: 8,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/edit-event',
                          );
                        },
                        icon: const Icon(
                          Icons.edit,
                        ),
                        label: const Text(
                          'Edit Event',
                        ),
                        style:
                        OutlinedButton
                            .styleFrom(
                          foregroundColor:
                          const Color(
                              0xFF6C5CE7),
                          side:
                          const BorderSide(
                            color: Color(
                                0xFF6C5CE7),
                            width: 2,
                          ),
                          minimumSize:
                          const Size(
                              double
                                  .infinity,
                              56),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      OutlinedButton.icon(
                        onPressed:
                        _cancelEvent,
                        icon: const Icon(
                          Icons.cancel,
                        ),
                        label: const Text(
                          'Cancel Event',
                        ),
                        style:
                        OutlinedButton
                            .styleFrom(
                          foregroundColor:
                          const Color(
                              0xFFEF4444),
                          side:
                          const BorderSide(
                            color: Color(
                                0xFFEF4444),
                            width: 2,
                          ),
                          minimumSize:
                          const Size(
                              double
                                  .infinity,
                              56),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 40),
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

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration:
          BoxDecoration(
            color:
            const Color(0xFFEEF2FF),
            borderRadius:
            BorderRadius.circular(
                12),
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
                      0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style:
                const TextStyle(
                  color: Color(
                      0xFF1F2937),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required String value,
    required String label,
    required Color valueColor,
    required Color labelColor,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
            color: iconColor,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight:
              FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}