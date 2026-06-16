import 'package:flutter/material.dart';

class MyEventInvitationsScreen extends StatefulWidget {
  const MyEventInvitationsScreen({super.key});

  @override
  State<MyEventInvitationsScreen> createState() =>
      _MyEventInvitationsScreenState();
}

class _MyEventInvitationsScreenState
    extends State<MyEventInvitationsScreen> {
  String activeTab = 'pending';

  final Map<String, List<Map<String, dynamic>>> invitations = {
    'pending': [
      {
        'id': 1,
        'eventName': 'Birthday Celebration',
        'hostName': 'Priya Sharma',
        'hostFlat': 'A201',
        'date': 'Jun 20, 2024',
        'time': '6:00 PM',
        'status': 'pending',
      },
      {
        'id': 2,
        'eventName': 'Diwali Party',
        'hostName': 'Ramesh Kumar',
        'hostFlat': 'B102',
        'date': 'Nov 1, 2024',
        'time': '7:00 PM',
        'status': 'pending',
      },
    ],
    'accepted': [
      {
        'id': 3,
        'eventName': 'Holi Celebration',
        'hostName': 'Amit Patel',
        'hostFlat': 'C205',
        'date': 'Mar 15, 2024',
        'time': '5:00 PM',
        'status': 'accepted',
      },
    ],
    'declined': [
      {
        'id': 4,
        'eventName': 'New Year Party',
        'hostName': 'Suresh Reddy',
        'hostFlat': 'A105',
        'date': 'Dec 31, 2023',
        'time': '11:00 PM',
        'status': 'declined',
      },
    ],
  };

  Color _statusBackground(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFFFEF3C7);
      case 'accepted':
        return const Color(0xFFD1FAE5);
      case 'declined':
        return const Color(0xFFFEE2E2);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _statusTextColor(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFF92400E);
      case 'accepted':
        return const Color(0xFF065F46);
      case 'declined':
        return const Color(0xFF991B1B);
      default:
        return const Color(0xFF6B7280);
    }
  }

  void _acceptInvitation(
      Map<String, dynamic> invitation) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Accepted invitation to ${invitation['eventName']}',
        ),
      ),
    );
  }

  void _declineInvitation(
      Map<String, dynamic> invitation) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Declined invitation to ${invitation['eventName']}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentInvitations =
        invitations[activeTab] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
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
                24,
              ),
              decoration:
              const BoxDecoration(
                gradient: LinearGradient(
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
                  InkWell(
                    onTap: () {
                      Navigator.pop(
                          context);
                    },
                    child: const Row(
                      mainAxisSize:
                      MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_back,
                          color:
                          Colors.white70,
                          size: 20,
                        ),
                        SizedBox(width: 8),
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
                  const SizedBox(height: 24),
                  const Text(
                    'My Invitations',
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Invitations you've received",
                    style: TextStyle(
                      color:
                      Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Tabs
            Transform.translate(
              offset:
              const Offset(0, -12),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Row(
                  children: [
                    _tabButton(
                        'pending'),
                    const SizedBox(
                        width: 8),
                    _tabButton(
                        'accepted'),
                    const SizedBox(
                        width: 8),
                    _tabButton(
                        'declined'),
                  ],
                ),
              ),
            ),

            // List
            Expanded(
              child: ListView.builder(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                itemCount:
                currentInvitations.length,
                itemBuilder:
                    (context, index) {
                  final invitation =
                  currentInvitations[
                  index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 12,
                    ),
                    padding:
                    const EdgeInsets.all(
                        16),
                    decoration:
                    BoxDecoration(
                      color:
                      Colors.white,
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
                      boxShadow: const [
                        BoxShadow(
                          color:
                          Color.fromRGBO(
                              0,
                              0,
                              0,
                              0.05),
                          blurRadius: 6,
                          offset:
                          Offset(
                              0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                    0xFFEEF2FF),
                                borderRadius:
                                BorderRadius.circular(
                                    12),
                              ),
                              child:
                              const Icon(
                                Icons
                                    .calendar_month,
                                color: Color(
                                    0xFF6C5CE7),
                                size: 28,
                              ),
                            ),

                            const SizedBox(
                                width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child:
                                        Text(
                                          invitation[
                                          'eventName'],
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(0xFF1F2937),
                                            fontSize:
                                            16,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding:
                                        const EdgeInsets.symmetric(
                                          horizontal:
                                          8,
                                          vertical:
                                          4,
                                        ),
                                        decoration:
                                        BoxDecoration(
                                          color:
                                          _statusBackground(
                                            invitation[
                                            'status'],
                                          ),
                                          borderRadius:
                                          BorderRadius.circular(
                                              8),
                                        ),
                                        child:
                                        Text(
                                          invitation[
                                          'status']
                                              .toString(),
                                          style:
                                          TextStyle(
                                            color:
                                            _statusTextColor(
                                              invitation[
                                              'status'],
                                            ),
                                            fontSize:
                                            11,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                      height:
                                      4),
                                  Text(
                                    'By ${invitation['hostName']} • ${invitation['hostFlat']}',
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF6B7280,
                                      ),
                                      fontSize:
                                      13,
                                    ),
                                  ),
                                  const SizedBox(
                                      height:
                                      6),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons
                                            .calendar_month,
                                        size:
                                        14,
                                        color:
                                        Color(
                                          0xFF9CA3AF,
                                        ),
                                      ),
                                      const SizedBox(
                                          width:
                                          4),
                                      Text(
                                        invitation[
                                        'date'],
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                            0xFF9CA3AF,
                                          ),
                                          fontSize:
                                          12,
                                        ),
                                      ),
                                      const SizedBox(
                                          width:
                                          12),
                                      const Icon(
                                        Icons
                                            .access_time,
                                        size:
                                        14,
                                        color:
                                        Color(
                                          0xFF9CA3AF,
                                        ),
                                      ),
                                      const SizedBox(
                                          width:
                                          4),
                                      Text(
                                        invitation[
                                        'time'],
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                            0xFF9CA3AF,
                                          ),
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

                        const SizedBox(
                            height: 16),

                        Row(
                          children: [
                            Expanded(
                              child:
                              ElevatedButton.icon(
                                onPressed:
                                    () {
                                  Navigator.pushNamed(
                                    context,
                                    '/event-invitation-received',
                                    arguments:
                                    invitation,
                                  );
                                },
                                icon:
                                const Icon(
                                  Icons
                                      .visibility,
                                  size:
                                  18,
                                  color:
                                  Color(
                                    0xFF6C5CE7,
                                  ),
                                ),
                                label:
                                const Text(
                                  'View',
                                ),
                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(
                                      0xFFEEF2FF),
                                  foregroundColor:
                                  const Color(
                                      0xFF6C5CE7),
                                  elevation:
                                  0,
                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(
                                        10),
                                  ),
                                ),
                              ),
                            ),

                            if (invitation[
                            'status'] ==
                                'pending') ...[
                              const SizedBox(
                                  width:
                                  8),
                              ElevatedButton.icon(
                                onPressed:
                                    () =>
                                    _acceptInvitation(
                                      invitation,
                                    ),
                                icon:
                                const Icon(
                                  Icons
                                      .check_circle,
                                  size:
                                  18,
                                ),
                                label:
                                const Text(
                                  'Accept',
                                ),
                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(
                                      0xFFD1FAE5),
                                  foregroundColor:
                                  const Color(
                                      0xFF10B981),
                                  elevation:
                                  0,
                                ),
                              ),
                              const SizedBox(
                                  width:
                                  8),
                              ElevatedButton.icon(
                                onPressed:
                                    () =>
                                    _declineInvitation(
                                      invitation,
                                    ),
                                icon:
                                const Icon(
                                  Icons
                                      .cancel,
                                  size:
                                  18,
                                ),
                                label:
                                const Text(
                                  'Decline',
                                ),
                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(
                                      0xFFFEE2E2),
                                  foregroundColor:
                                  const Color(
                                      0xFFEF4444),
                                  elevation:
                                  0,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String tab) {
    final bool selected =
        activeTab == tab;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            activeTab = tab;
          });
        },
        child: Container(
          padding:
          const EdgeInsets.symmetric(
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(
                0xFF6C5CE7)
                : Colors.white,
            borderRadius:
            BorderRadius.circular(
                12),
            border: selected
                ? null
                : Border.all(
              color: const Color(
                  0xFFE5E7EB),
            ),
            boxShadow: selected
                ? const [
              BoxShadow(
                color:
                Color.fromRGBO(
                    108,
                    92,
                    231,
                    0.25),
                blurRadius:
                10,
                offset:
                Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Text(
            '${tab[0].toUpperCase()}${tab.substring(1)}',
            textAlign:
            TextAlign.center,
            style: TextStyle(
              color: selected
                  ? Colors.white
                  : const Color(
                  0xFF6B7280),
              fontSize: 14,
              fontWeight:
              FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}