import 'package:flutter/material.dart';

class VisitorApprovalScreen extends StatefulWidget {
  const VisitorApprovalScreen({super.key});

  @override
  State<VisitorApprovalScreen> createState() =>
      _VisitorApprovalScreenState();
}

class _VisitorApprovalScreenState
    extends State<VisitorApprovalScreen> {
  String activeTab = 'pending';

  final Map<String, List<Map<String, dynamic>>> visitors = {
    'pending': [
      {
        'id': 1,
        'name': 'Ramesh Kumar',
        'purpose': 'Delivery',
        'time': '10:30 AM',
        'status': 'pending',
      },
      {
        'id': 2,
        'name': 'Priya Sharma',
        'purpose': 'Guest Visit',
        'time': '2:00 PM',
        'status': 'pending',
      },
    ],
    'approved': [
      {
        'id': 3,
        'name': 'Amit Patel',
        'purpose': 'Courier',
        'time': '9:00 AM',
        'status': 'approved',
        'approvedAt': 'Today, 9:05 AM',
      },
    ],
    'history': [
      {
        'id': 4,
        'name': 'Suresh Reddy',
        'purpose': 'Plumber',
        'time': 'Yesterday, 3:00 PM',
        'status': 'approved',
      },
      {
        'id': 5,
        'name': 'Neha Gupta',
        'purpose': 'Guest Visit',
        'time': '2 days ago',
        'status': 'rejected',
      },
    ],
  };

  void handleApprove(
      Map<String, dynamic> visitor,
      ) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          '${visitor['name']} approved',
        ),
      ),
    );
  }

  void handleReject(
      Map<String, dynamic> visitor,
      ) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          '${visitor['name']} rejected',
        ),
      ),
    );
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFFFEF3C7);
      case 'approved':
        return const Color(0xFFD1FAE5);
      case 'rejected':
        return const Color(0xFFFEE2E2);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _statusText(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFF92400E);
      case 'approved':
        return const Color(0xFF065F46);
      case 'rejected':
        return const Color(0xFF991B1B);
      default:
        return const Color(0xFF6B7280);
    }
  }

  String _capitalize(String value) {
    return value[0].toUpperCase() +
        value.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final visitorList =
        visitors[activeTab] ?? [];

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
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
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
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                        height: 24),
                    const Text(
                      'Visitors',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                        height: 6),
                    const Text(
                      'Manage visitor approvals',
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
              Padding(
                padding:
                const EdgeInsets
                    .fromLTRB(
                  24,
                  12,
                  24,
                  16,
                ),
                child: Row(
                  children: [
                    _buildTab(
                      title: 'Pending',
                      value: 'pending',
                    ),
                    const SizedBox(
                        width: 8),
                    _buildTab(
                      title: 'Approved',
                      value: 'approved',
                    ),
                    const SizedBox(
                        width: 8),
                    _buildTab(
                      title: 'History',
                      value: 'history',
                    ),
                  ],
                ),
              ),

              // Visitor List
              Padding(
                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  children:
                  visitorList.map(
                        (visitor) {
                      final status =
                      visitor[
                      'status'];

                      return Container(
                        width:
                        double.infinity,
                        margin:
                        const EdgeInsets
                            .only(
                          bottom: 12,
                        ),
                        padding:
                        const EdgeInsets
                            .all(16),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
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
                        Column(
                          children: [
                            Row(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width:
                                  56,
                                  height:
                                  56,
                                  decoration:
                                  const BoxDecoration(
                                    shape:
                                    BoxShape
                                        .circle,
                                    gradient:
                                    LinearGradient(
                                      colors: [
                                        Color(
                                            0xFF6C5CE7),
                                        Color(
                                            0xFF5B4CD4),
                                      ],
                                    ),
                                  ),
                                  child:
                                  Center(
                                    child:
                                    Text(
                                      visitor[
                                      'name']
                                          .toString()[0],
                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.white,
                                        fontSize:
                                        20,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                    width:
                                    12),

                                Expanded(
                                  child:
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child:
                                            Text(
                                              visitor[
                                              'name'],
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
                                          ),
                                          Container(
                                            padding:
                                            const EdgeInsets.symmetric(
                                              horizontal:
                                              10,
                                              vertical:
                                              4,
                                            ),
                                            decoration:
                                            BoxDecoration(
                                              color:
                                              _statusBg(
                                                status,
                                              ),
                                              borderRadius:
                                              BorderRadius.circular(
                                                  8),
                                            ),
                                            child:
                                            Text(
                                              _capitalize(
                                                status,
                                              ),
                                              style:
                                              TextStyle(
                                                color:
                                                _statusText(
                                                  status,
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
                                        visitor[
                                        'purpose'],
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

                                      const SizedBox(
                                          height:
                                          8),

                                      Row(
                                        children: [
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
                                            visitor[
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

                                      if (visitor[
                                      'approvedAt'] !=
                                          null)
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(
                                            top:
                                            4,
                                          ),
                                          child:
                                          Text(
                                            'Approved: ${visitor['approvedAt']}',
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xFF10B981,
                                              ),
                                              fontSize:
                                              12,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            if (status ==
                                'pending')
                              Padding(
                                padding:
                                const EdgeInsets
                                    .only(
                                  top: 16,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child:
                                      OutlinedButton.icon(
                                        onPressed:
                                            () =>
                                            handleReject(
                                              visitor,
                                            ),
                                        icon:
                                        const Icon(
                                          Icons
                                              .cancel,
                                          color:
                                          Color(
                                            0xFFEF4444,
                                          ),
                                        ),
                                        label:
                                        const Text(
                                          'Reject',
                                          style:
                                          TextStyle(
                                            color:
                                            Color(
                                              0xFFEF4444,
                                            ),
                                          ),
                                        ),
                                        style:
                                        OutlinedButton.styleFrom(
                                          side:
                                          const BorderSide(
                                            color:
                                            Color(
                                              0xFFEF4444,
                                            ),
                                            width:
                                            2,
                                          ),
                                          shape:
                                          RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                10),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                        width:
                                        10),
                                    Expanded(
                                      child:
                                      ElevatedButton.icon(
                                        onPressed:
                                            () =>
                                            handleApprove(
                                              visitor,
                                            ),
                                        icon:
                                        const Icon(
                                          Icons
                                              .check_circle,
                                          color:
                                          Colors.white,
                                        ),
                                        label:
                                        const Text(
                                          'Approve',
                                          style:
                                          TextStyle(
                                            color:
                                            Colors.white,
                                          ),
                                        ),
                                        style:
                                        ElevatedButton.styleFrom(
                                          backgroundColor:
                                          const Color(
                                            0xFF10B981,
                                          ),
                                          shape:
                                          RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                10),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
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

  Widget _buildTab({
    required String title,
    required String value,
  }) {
    final isSelected =
        activeTab == value;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            activeTab = value;
          });
        },
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(
                0xFF6C5CE7)
                : Colors.white,
            borderRadius:
            BorderRadius.circular(
                12),
            border: isSelected
                ? null
                : Border.all(
              color:
              const Color(
                0xFFE5E7EB,
              ),
            ),
            boxShadow: isSelected
                ? const [
              BoxShadow(
                color:
                Color.fromRGBO(
                  108,
                  92,
                  231,
                  0.25,
                ),
                blurRadius: 8,
                offset:
                Offset(0, 3),
              ),
            ]
                : null,
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : const Color(
                    0xFF6B7280),
                fontSize: 14,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}