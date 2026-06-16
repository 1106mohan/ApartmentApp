import 'package:flutter/material.dart';

class ResidentComplaintsScreen extends StatefulWidget {
  const ResidentComplaintsScreen({super.key});

  @override
  State<ResidentComplaintsScreen> createState() =>
      _ResidentComplaintsScreenState();
}

class _ResidentComplaintsScreenState
    extends State<ResidentComplaintsScreen> {
  final List<Map<String, dynamic>> complaints = [
    {
      'id': 1,
      'title': 'Water Leakage in Bathroom',
      'description': 'Water leaking from ceiling',
      'status': 'open',
      'createdDate': 'Jun 8, 2024',
      'priority': 'high',
    },
    {
      'id': 2,
      'title': 'Elevator Not Working',
      'description': 'Lift stuck on 3rd floor',
      'status': 'assigned',
      'createdDate': 'Jun 5, 2024',
      'priority': 'medium',
      'assignedTo': 'Maintenance Team',
    },
    {
      'id': 3,
      'title': 'Common Area Lighting',
      'description': 'Bulb not working in corridor',
      'status': 'resolved',
      'createdDate': 'Jun 1, 2024',
      'priority': 'low',
      'resolvedDate': 'Jun 3, 2024',
    },
  ];

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return const Color(0xFFEF4444);
      case 'medium':
        return const Color(0xFFF59E0B);
      case 'low':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFF6B7280);
    }
  }

  Color _getStatusBackground(String status) {
    switch (status) {
      case 'open':
        return const Color(0xFFFEF3C7);
      case 'assigned':
        return const Color(0xFFDBEAFE);
      case 'resolved':
        return const Color(0xFFD1FAE5);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status) {
      case 'open':
        return const Color(0xFF92400E);
      case 'assigned':
        return const Color(0xFF1E40AF);
      case 'resolved':
        return const Color(0xFF065F46);
      default:
        return const Color(0xFF6B7280);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      floatingActionButton: Container(
        width: 56,
        height: 56,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6C5CE7),
              Color(0xFF5B4CD4),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(
                108,
                92,
                231,
                0.30,
              ),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          elevation: 0,
          backgroundColor: Colors.transparent,
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/create-complaint',
            );
          },
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                24,
                24,
                24,
                24,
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
                    'Complaints',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Track your complaints',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Complaints List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: complaints.length,
                itemBuilder: (
                    context,
                    index,
                    ) {
                  final complaint =
                  complaints[index];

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
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(
                          16),
                      border: Border.all(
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
                          blurRadius: 6,
                          offset:
                          Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [
                                  Text(
                                    complaint[
                                    'title'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF1F2937,
                                      ),
                                      fontSize:
                                      16,
                                      fontWeight:
                                      FontWeight
                                          .w600,
                                    ),
                                  ),
                                  const SizedBox(
                                      height:
                                      4),
                                  Text(
                                    complaint[
                                    'description'],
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
                                ],
                              ),
                            ),

                            Container(
                              width: 12,
                              height: 12,
                              margin:
                              const EdgeInsets
                                  .only(
                                left: 8,
                                top: 4,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                _getPriorityColor(
                                  complaint[
                                  'priority'],
                                ),
                                shape:
                                BoxShape
                                    .circle,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 12),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                          children: [
                            Container(
                              padding:
                              const EdgeInsets
                                  .symmetric(
                                horizontal:
                                12,
                                vertical: 4,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                _getStatusBackground(
                                  complaint[
                                  'status'],
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                    8),
                              ),
                              child: Text(
                                complaint[
                                'status']
                                    .toString()
                                    .replaceFirst(
                                  complaint[
                                  'status']
                                  [0],
                                  complaint[
                                  'status']
                                  [0]
                                      .toUpperCase(),
                                ),
                                style:
                                TextStyle(
                                  color:
                                  _getStatusTextColor(
                                    complaint[
                                    'status'],
                                  ),
                                  fontSize:
                                  12,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ),

                            Row(
                              children: [
                                const Icon(
                                  Icons
                                      .access_time,
                                  size: 14,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                ),
                                const SizedBox(
                                    width:
                                    4),
                                Text(
                                  complaint[
                                  'createdDate'],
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

                        if (complaint[
                        'status'] ==
                            'assigned')
                          Container(
                            width:
                            double.infinity,
                            margin:
                            const EdgeInsets
                                .only(
                              top: 12,
                            ),
                            padding:
                            const EdgeInsets
                                .all(10),
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFF8F9FD),
                              borderRadius:
                              BorderRadius.circular(
                                  8),
                            ),
                            child: Text(
                              'Assigned to: ${complaint['assignedTo']}',
                              style:
                              const TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                12,
                              ),
                            ),
                          ),

                        if (complaint[
                        'status'] ==
                            'resolved')
                          Padding(
                            padding:
                            const EdgeInsets
                                .only(
                              top: 12,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons
                                      .check_circle,
                                  color:
                                  Color(
                                    0xFF10B981,
                                  ),
                                  size: 16,
                                ),
                                const SizedBox(
                                    width:
                                    8),
                                Text(
                                  'Resolved on ${complaint['resolvedDate']}',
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
                              ],
                            ),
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
}