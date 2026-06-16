import 'package:flutter/material.dart';

class SentInvitationsScreen extends StatefulWidget {
  const SentInvitationsScreen({super.key});

  @override
  State<SentInvitationsScreen> createState() =>
      _SentInvitationsScreenState();
}

class _SentInvitationsScreenState
    extends State<SentInvitationsScreen> {
  Map<String, dynamic>? invitationData;

  final List<Map<String, dynamic>> invitations = [
    {
      'flat': 'A101',
      'resident': 'Ramesh Kumar',
      'status': 'accepted',
      'respondedAt': '2 hours ago',
    },
    {
      'flat': 'A102',
      'resident': 'Priya Sharma',
      'status': 'accepted',
      'respondedAt': '5 hours ago',
    },
    {
      'flat': 'A103',
      'resident': 'Amit Patel',
      'status': 'pending',
    },
    {
      'flat': 'A201',
      'resident': 'Suresh Reddy',
      'status': 'accepted',
      'respondedAt': '1 day ago',
    },
    {
      'flat': 'B201',
      'resident': 'Neha Gupta',
      'status': 'pending',
    },
    {
      'flat': 'B202',
      'resident': 'Vikram Singh',
      'status': 'accepted',
      'respondedAt': '3 hours ago',
    },
    {
      'flat': 'B205',
      'resident': 'Kavita Desai',
      'status': 'declined',
      'respondedAt': '1 day ago',
    },
    {
      'flat': 'C101',
      'resident': 'Rajesh Yadav',
      'status': 'pending',
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)?.settings.arguments;

    if (args is Map<String, dynamic>) {
      invitationData = args;
    }
  }

  int get acceptedCount =>
      invitations
          .where(
            (item) =>
        item['status'] == 'accepted',
      )
          .length;

  int get pendingCount =>
      invitations
          .where(
            (item) =>
        item['status'] == 'pending',
      )
          .length;

  int get declinedCount =>
      invitations
          .where(
            (item) =>
        item['status'] == 'declined',
      )
          .length;

  Color getStatusBackground(
      String status) {
    switch (status) {
      case 'accepted':
        return const Color(
            0xFFD1FAE5);
      case 'pending':
        return const Color(
            0xFFFEF3C7);
      case 'declined':
        return const Color(
            0xFFFEE2E2);
      default:
        return const Color(
            0xFFF3F4F6);
    }
  }

  Color getStatusTextColor(
      String status) {
    switch (status) {
      case 'accepted':
        return const Color(
            0xFF065F46);
      case 'pending':
        return const Color(
            0xFF92400E);
      case 'declined':
        return const Color(
            0xFF991B1B);
      default:
        return const Color(
            0xFF6B7280);
    }
  }

  Widget getStatusIcon(
      String status) {
    switch (status) {
      case 'accepted':
        return const Icon(
          Icons.check_circle,
          color: Color(
              0xFF10B981),
          size: 22,
        );

      case 'pending':
        return const Icon(
          Icons.access_time,
          color: Color(
              0xFFF59E0B),
          size: 22,
        );

      case 'declined':
        return const Icon(
          Icons.cancel,
          color: Color(
              0xFFEF4444),
          size: 22,
        );

      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalInvitations =
        invitations.length;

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
                  32,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment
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
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child:
                      const Row(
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
                              width:
                              8),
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
                    const SizedBox(
                        height:
                        24),
                    const Text(
                      'Invitation Status',
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                        fontSize:
                        28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                        height: 6),
                    Text(
                      invitationData?[
                      'eventName'] ??
                          'Event',
                      style:
                      const TextStyle(
                        color:
                        Colors.white70,
                        fontSize:
                        14,
                      ),
                    ),
                  ],
                ),
              ),

              // Summary Card
              Transform.translate(
                offset:
                const Offset(
                    0, -16),
                child: Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal:
                    24,
                  ),
                  child: Container(
                    width:
                    double.infinity,
                    padding:
                    const EdgeInsets
                        .all(20),
                    decoration:
                    BoxDecoration(
                      color:
                      Colors.white,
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
                    child:
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        const Text(
                          'Total Invitations Sent',
                          style:
                          TextStyle(
                            color:
                            Color(
                              0xFF6B7280,
                            ),
                            fontSize:
                            14,
                          ),
                        ),
                        const SizedBox(
                            height:
                            12),
                        Text(
                          totalInvitations
                              .toString(),
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6C5CE7),
                            fontSize: 32,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                            height:
                            16),
                        Row(
                          children: [
                            Expanded(
                              child:
                              _buildStatCard(
                                acceptedCount
                                    .toString(),
                                'Accepted',
                                const Color(
                                    0xFFD1FAE5),
                                const Color(
                                    0xFF10B981),
                                const Color(
                                    0xFF065F46),
                              ),
                            ),
                            const SizedBox(
                                width:
                                8),
                            Expanded(
                              child:
                              _buildStatCard(
                                pendingCount
                                    .toString(),
                                'Pending',
                                const Color(
                                    0xFFFEF3C7),
                                const Color(
                                    0xFFF59E0B),
                                const Color(
                                    0xFF92400E),
                              ),
                            ),
                            const SizedBox(
                                width:
                                8),
                            Expanded(
                              child:
                              _buildStatCard(
                                declinedCount
                                    .toString(),
                                'Declined',
                                const Color(
                                    0xFFFEE2E2),
                                const Color(
                                    0xFFEF4444),
                                const Color(
                                    0xFF991B1B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  children:
                  invitations.map(
                        (invitation) {
                      final status =
                      invitation[
                      'status'];

                      return Container(
                        width:
                        double.infinity,
                        margin:
                        const EdgeInsets.only(
                          bottom: 12,
                        ),
                        padding:
                        const EdgeInsets
                            .all(
                            16),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                              12),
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
                                0.05,
                              ),
                              blurRadius:
                              6,
                              offset:
                              Offset(
                                  0,
                                  2),
                            ),
                          ],
                        ),
                        child:
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            getStatusIcon(
                                status),

                            const SizedBox(
                                width:
                                12),

                            Expanded(
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    invitation[
                                    'flat'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF1F2937,
                                      ),
                                      fontSize:
                                      16,
                                      fontWeight:
                                      FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(
                                      height:
                                      4),
                                  Text(
                                    invitation[
                                    'resident'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF6B7280,
                                      ),
                                      fontSize:
                                      14,
                                    ),
                                  ),
                                  if (invitation[
                                  'respondedAt'] !=
                                      null)
                                    Padding(
                                      padding:
                                      const EdgeInsets.only(
                                          top:
                                          4),
                                      child:
                                      Text(
                                        invitation[
                                        'respondedAt'],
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
                                    ),
                                ],
                              ),
                            ),

                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                                vertical:
                                6,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                getStatusBackground(
                                  status,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                    8),
                              ),
                              child:
                              Text(
                                status[0]
                                    .toUpperCase() +
                                    status.substring(
                                        1),
                                style:
                                TextStyle(
                                  color:
                                  getStatusTextColor(
                                    status,
                                  ),
                                  fontSize:
                                  12,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                ),
              ),

              const SizedBox(
                  height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String value,
      String title,
      Color bgColor,
      Color valueColor,
      Color textColor,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}