import 'package:flutter/material.dart';

class VisitorHistoryRecord {
  final int id;
  final String name;
  final String purpose;
  final String flat;
  final String entryTime;
  final String exitTime;
  final String status;

  const VisitorHistoryRecord({
    required this.id,
    required this.name,
    required this.purpose,
    required this.flat,
    required this.entryTime,
    required this.exitTime,
    required this.status,
  });
}

class VisitorHistoryScreen extends StatefulWidget {
  const VisitorHistoryScreen({super.key});

  @override
  State<VisitorHistoryScreen> createState() =>
      _VisitorHistoryScreenState();
}

class _VisitorHistoryScreenState
    extends State<VisitorHistoryScreen> {
  final TextEditingController searchController =
  TextEditingController();

  String filter = 'today';

  final List<VisitorHistoryRecord> history =
  const [
    VisitorHistoryRecord(
      id: 1,
      name: 'Rajesh Kumar',
      purpose: 'Guest',
      flat: 'A101',
      entryTime: '10:30 AM',
      exitTime: '1:30 PM',
      status: 'completed',
    ),
    VisitorHistoryRecord(
      id: 2,
      name: 'Priya Sharma',
      purpose: 'Delivery',
      flat: 'B205',
      entryTime: '11:45 AM',
      exitTime: '12:00 PM',
      status: 'completed',
    ),
    VisitorHistoryRecord(
      id: 3,
      name: 'Amit Patel',
      purpose: 'Maintenance',
      flat: 'C102',
      entryTime: '9:00 AM',
      exitTime: '11:00 AM',
      status: 'completed',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<VisitorHistoryRecord>
  get filteredHistory {
    if (searchController.text
        .trim()
        .isEmpty) {
      return history;
    }

    final query =
    searchController.text.toLowerCase();

    return history.where((record) {
      return record.name
          .toLowerCase()
          .contains(query) ||
          record.purpose
              .toLowerCase()
              .contains(query) ||
          record.flat
              .toLowerCase()
              .contains(query);
    }).toList();
  }

  Widget _filterButton({
    required String value,
    required String label,
  }) {
    final bool isSelected =
        filter == value;

    return InkWell(
      onTap: () {
        setState(() {
          filter = value;
        });
      },
      borderRadius:
      BorderRadius.circular(8),
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(
            0xFF6C5CE7,
          )
              : Colors.white,
          borderRadius:
          BorderRadius.circular(
            8,
          ),
          border: isSelected
              ? null
              : Border.all(
            color:
            const Color(
              0xFFE5E7EB,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? Colors.white
                : const Color(
              0xFF6B7280,
            ),
            fontSize: 13,
            fontWeight:
            FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _historyCard(
      VisitorHistoryRecord record,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(12),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Text(
                      record.name,
                      style:
                      const TextStyle(
                        color:
                        Color(
                          0xFF1F2937,
                        ),
                        fontSize: 16,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      '${record.purpose} • ${record.flat}',
                      style:
                      const TextStyle(
                        color:
                        Color(
                          0xFF6B7280,
                        ),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration:
                BoxDecoration(
                  color:
                  const Color(
                    0xFFD1FAE5,
                  ),
                  borderRadius:
                  BorderRadius.circular(
                    8,
                  ),
                ),
                child: const Text(
                  'Completed',
                  style: TextStyle(
                    color:
                    Color(
                      0xFF065F46,
                    ),
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.access_time,
                size: 14,
                color:
                Color(0xFF6B7280),
              ),
              const SizedBox(width: 4),
              Text(
                'Entry: ${record.entryTime}',
                style:
                const TextStyle(
                  color:
                  Color(
                    0xFF6B7280,
                  ),
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.access_time,
                size: 14,
                color:
                Color(0xFF6B7280),
              ),
              const SizedBox(width: 4),
              Text(
                'Exit: ${record.exitTime}',
                style:
                const TextStyle(
                  color:
                  Color(
                    0xFF6B7280,
                  ),
                  fontSize: 12,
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
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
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
                  Alignment
                      .bottomRight,
                  colors: [
                    Color(
                      0xFF6C5CE7,
                    ),
                    Color(
                      0xFF5B4CD4,
                    ),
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
                        context,
                      );
                    },
                    child:
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white70,
                            size: 20,
                          ),
                          SizedBox(
                            width: 8,
                          ),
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
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  const Text(
                    'Visitor History',
                    style:
                    TextStyle(
                      color:
                      Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight
                          .w700,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    'All visitor records',
                    style:
                    TextStyle(
                      color:
                      Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child:
              SingleChildScrollView(
                child: Padding(
                  padding:
                  const EdgeInsets.all(
                    24,
                  ),
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection:
                        Axis.horizontal,
                        child: Row(
                          children: [
                            _filterButton(
                              value:
                              'today',
                              label:
                              'Today',
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            _filterButton(
                              value:
                              'week',
                              label:
                              'This Week',
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            _filterButton(
                              value:
                              'month',
                              label:
                              'This Month',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Container(
                        padding:
                        const EdgeInsets.all(
                          16,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                          border:
                          Border.all(
                            color:
                            const Color(
                              0xFFE5E7EB,
                            ),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color(
                                0x0A000000,
                              ),
                              blurRadius:
                              6,
                              offset:
                              Offset(
                                0,
                                2,
                              ),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.search,
                              color:
                              Color(
                                0xFF9CA3AF,
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Expanded(
                              child:
                              TextField(
                                controller:
                                searchController,
                                onChanged:
                                    (_) {
                                  setState(
                                          () {});
                                },
                                decoration:
                                const InputDecoration(
                                  hintText:
                                  'Search visitor',
                                  border:
                                  InputBorder.none,
                                  isDense:
                                  true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Column(
                        children:
                        filteredHistory
                            .map(
                              (
                              record,
                              ) {
                            return Padding(
                              padding:
                              const EdgeInsets.only(
                                bottom:
                                12,
                              ),
                              child:
                              _historyCard(
                                record,
                              ),
                            );
                          },
                        ).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}