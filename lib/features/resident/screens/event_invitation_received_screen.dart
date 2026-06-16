import 'package:flutter/material.dart';

class EventInvitationReceivedScreen extends StatefulWidget {
  const EventInvitationReceivedScreen({super.key});

  @override
  State<EventInvitationReceivedScreen> createState() =>
      _EventInvitationReceivedScreenState();
}

class _EventInvitationReceivedScreenState
    extends State<EventInvitationReceivedScreen> {
  void _acceptInvitation() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invitation accepted!'),
      ),
    );

    Navigator.pop(context);
  }

  void _declineInvitation() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invitation declined!'),
      ),
    );

    Navigator.pop(context);
  }

  void _maybeLater() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Marked as maybe later'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? invitation =
    ModalRoute.of(context)?.settings.arguments
    as Map<String, dynamic>?;

    final String eventName =
        invitation?['name'] ?? 'Birthday Celebration';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  96,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            color: Colors.white70,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Back',
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Invitation',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "You've been invited to an event",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Event Banner
              Transform.translate(
                offset: const Offset(0, -64),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient:
                      const LinearGradient(
                        begin:
                        Alignment.topLeft,
                        end: Alignment
                            .bottomRight,
                        colors: [
                          Color(0xFF8B5CF6),
                          Color(0xFF6C5CE7),
                        ],
                      ),
                      borderRadius:
                      BorderRadius.circular(
                          16),
                      boxShadow: const [
                        BoxShadow(
                          color:
                          Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.15),
                          blurRadius: 12,
                          offset:
                          Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.calendar_month,
                        size: 80,
                        color:
                        Color.fromRGBO(
                            255,
                            255,
                            255,
                            0.5),
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  children: [
                    // Event Details Card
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
                            .circular(16),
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
                                0.08),
                            blurRadius:
                            12,
                            offset:
                            Offset(
                                0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            eventName,
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize: 24,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 20),

                          _detailItem(
                            icon:
                            Icons.person,
                            title: 'Host',
                            value:
                            'Priya Sharma',
                          ),

                          const SizedBox(
                              height: 16),

                          _detailItem(
                            icon: Icons.home,
                            title:
                            'Host Flat',
                            value: 'A201',
                          ),

                          const SizedBox(
                              height: 16),

                          _detailItem(
                            icon: Icons
                                .calendar_month,
                            title: 'Date',
                            value:
                            'June 20, 2024',
                          ),

                          const SizedBox(
                              height: 16),

                          _detailItem(
                            icon: Icons
                                .access_time,
                            title: 'Time',
                            value:
                            '6:00 PM onwards',
                          ),

                          const SizedBox(
                              height: 16),

                          _detailItem(
                            icon: Icons
                                .location_on,
                            title:
                            'Venue',
                            value:
                            'Flat A201',
                          ),

                          const SizedBox(
                              height: 20),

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
                                  0xFFF8F9FD),
                              borderRadius:
                              BorderRadius.circular(
                                  12),
                            ),
                            child: const Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [
                                Text(
                                  'Description',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                      0xFF6B7280,
                                    ),
                                    fontSize:
                                    13,
                                  ),
                                ),
                                SizedBox(
                                    height:
                                    6),
                                Text(
                                  'Join us for a wonderful birthday celebration with food, music, and lots of fun! Looking forward to celebrating together.',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                      0xFF1F2937,
                                    ),
                                    fontSize:
                                    14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    // Accept Button
                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child:
                      ElevatedButton.icon(
                        onPressed:
                        _acceptInvitation,
                        icon:
                        const Icon(
                          Icons
                              .check_circle,
                          color: Colors
                              .white,
                        ),
                        label:
                        const Text(
                          'Accept',
                          style:
                          TextStyle(
                            color: Colors
                                .white,
                            fontWeight:
                            FontWeight
                                .w600,
                          ),
                        ),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF10B981),
                          elevation: 8,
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

                    // Decline Button
                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child:
                      OutlinedButton.icon(
                        onPressed:
                        _declineInvitation,
                        icon:
                        const Icon(
                          Icons.cancel,
                        ),
                        label:
                        const Text(
                          'Decline',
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

                    // Maybe Later Button
                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child:
                      OutlinedButton.icon(
                        onPressed:
                        _maybeLater,
                        icon:
                        const Icon(
                          Icons
                              .schedule,
                        ),
                        label:
                        const Text(
                          'Maybe Later',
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
                        height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailItem({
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
            color:
            const Color(0xFFEEF2FF),
            borderRadius:
            BorderRadius.circular(
                12),
          ),
          child: Icon(
            icon,
            size: 20,
            color:
            const Color(0xFF6C5CE7),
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
}