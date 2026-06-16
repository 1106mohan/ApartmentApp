import 'package:flutter/material.dart';

class PendingVisitor {
  final int id;
  final String name;
  final String flat;
  final String purpose;
  final String time;
  final String status;

  const PendingVisitor({
    required this.id,
    required this.name,
    required this.flat,
    required this.purpose,
    required this.time,
    required this.status,
  });
}

class PendingDelivery {
  final int id;
  final String partner;
  final String flat;
  final String deliveryPerson;
  final String time;
  final String status;

  const PendingDelivery({
    required this.id,
    required this.partner,
    required this.flat,
    required this.deliveryPerson,
    required this.time,
    required this.status,
  });
}

class PendingApprovalsScreen extends StatefulWidget {
  const PendingApprovalsScreen({super.key});

  @override
  State<PendingApprovalsScreen> createState() =>
      _PendingApprovalsScreenState();
}

class _PendingApprovalsScreenState
    extends State<PendingApprovalsScreen> {
  String activeTab = 'visitors';

  final TextEditingController searchController =
  TextEditingController();

  final List<PendingVisitor> visitors = const [
    PendingVisitor(
      id: 1,
      name: 'Rajesh Kumar',
      flat: 'A101',
      purpose: 'Guest',
      time: '10 mins ago',
      status: 'pending',
    ),
    PendingVisitor(
      id: 2,
      name: 'Amit Sharma',
      flat: 'B205',
      purpose: 'Maintenance Staff',
      time: '25 mins ago',
      status: 'pending',
    ),
    PendingVisitor(
      id: 3,
      name: 'Priya Gupta',
      flat: 'C102',
      purpose: 'Delivery',
      time: '45 mins ago',
      status: 'pending',
    ),
  ];

  final List<PendingDelivery> deliveries = const [
    PendingDelivery(
      id: 1,
      partner: 'Amazon',
      flat: 'A201',
      deliveryPerson: 'Ramesh',
      time: '5 mins ago',
      status: 'pending',
    ),
    PendingDelivery(
      id: 2,
      partner: 'Swiggy',
      flat: 'B102',
      deliveryPerson: 'Suresh',
      time: '15 mins ago',
      status: 'pending',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<PendingVisitor> get filteredVisitors {
    if (searchController.text.isEmpty) {
      return visitors;
    }

    return visitors.where((visitor) {
      final query =
      searchController.text.toLowerCase();

      return visitor.name
          .toLowerCase()
          .contains(query) ||
          visitor.flat
              .toLowerCase()
              .contains(query) ||
          visitor.purpose
              .toLowerCase()
              .contains(query);
    }).toList();
  }

  List<PendingDelivery> get filteredDeliveries {
    if (searchController.text.isEmpty) {
      return deliveries;
    }

    return deliveries.where((delivery) {
      final query =
      searchController.text.toLowerCase();

      return delivery.partner
          .toLowerCase()
          .contains(query) ||
          delivery.flat
              .toLowerCase()
              .contains(query) ||
          delivery.deliveryPerson
              .toLowerCase()
              .contains(query);
    }).toList();
  }

  Widget _buildTabButton(
      String value,
      String label,
      ) {
    final bool isSelected =
        activeTab == value;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            activeTab = value;
          });
        },
        borderRadius:
        BorderRadius.circular(12),
        child: Container(
          padding:
          const EdgeInsets.symmetric(
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(
              0xFF6C5CE7,
            )
                : Colors.white,
            borderRadius:
            BorderRadius.circular(
              12,
            ),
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
                Color(0x226C5CE7),
                blurRadius: 12,
                offset:
                Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : const Color(
                0xFF6B7280,
              ),
              fontSize: 14,
              fontWeight:
              FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _pendingBadge() {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(
          0xFFFEF3C7,
        ),
        borderRadius:
        BorderRadius.circular(8),
      ),
      child: const Text(
        'Pending',
        style: TextStyle(
          color: Color(
            0xFF92400E,
          ),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _clockIconBox() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(
          0xFFFEF3C7,
        ),
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.access_time,
        color: Color(
          0xFFF59E0B,
        ),
        size: 20,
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
                16,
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
                    'Pending Approvals',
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
                    'Awaiting resident approval',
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

            Transform.translate(
              offset: const Offset(
                0,
                -12,
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Row(
                  children: [
                    _buildTabButton(
                      'visitors',
                      'Visitors',
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    _buildTabButton(
                      'deliveries',
                      'Deliveries',
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Container(
                padding:
                const EdgeInsets.all(
                  16,
                ),
                decoration:
                BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius
                      .circular(12),
                  border: Border.all(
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
                      blurRadius: 6,
                      offset:
                      Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search,
                      color: Color(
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
                          'Search...',
                          border:
                          InputBorder
                              .none,
                          isDense:
                          true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Expanded(
              child:
              ListView(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                children: activeTab ==
                    'visitors'
                    ? filteredVisitors
                    .map(
                      (
                      visitor,
                      ) {
                    return Container(
                      margin:
                      const EdgeInsets.only(
                        bottom:
                        12,
                      ),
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
                      child:
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child:
                                Row(
                                  children: [
                                    _clockIconBox(),
                                    const SizedBox(
                                      width:
                                      12,
                                    ),
                                    Expanded(
                                      child:
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            visitor.name,
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xFF1F2937,
                                              ),
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(
                                            height:
                                            4,
                                          ),
                                          Text(
                                            '${visitor.flat} • ${visitor.purpose}',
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
                                  ],
                                ),
                              ),
                              _pendingBadge(),
                            ],
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            visitor.time,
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
                            height: 12,
                          ),
                          SizedBox(
                            width:
                            double.infinity,
                            child:
                            ElevatedButton.icon(
                              onPressed:
                                  () {
                                Navigator.pushNamed(
                                  context,
                                  '/visitor-details',
                                  arguments: {
                                    'name': visitor.name,
                                    'flat': visitor.flat,
                                    'purpose': visitor.purpose,
                                  },
                                );
                              },
                              icon:
                              const Icon(
                                Icons.visibility,
                                size:
                                18,
                              ),
                              label:
                              const Text(
                                'View Details',
                              ),
                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                const Color(
                                  0xFFEEF2FF,
                                ),
                                foregroundColor:
                                const Color(
                                  0xFF6C5CE7,
                                ),
                                elevation:
                                0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
                    .toList()
                    : filteredDeliveries
                    .map(
                      (
                      delivery,
                      ) {
                    return Container(
                      margin:
                      const EdgeInsets.only(
                        bottom:
                        12,
                      ),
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
                      child:
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child:
                                Row(
                                  children: [
                                    _clockIconBox(),
                                    const SizedBox(
                                      width:
                                      12,
                                    ),
                                    Expanded(
                                      child:
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            delivery.partner,
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xFF1F2937,
                                              ),
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(
                                            height:
                                            4,
                                          ),
                                          Text(
                                            '${delivery.flat} • ${delivery.deliveryPerson}',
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
                                  ],
                                ),
                              ),
                              _pendingBadge(),
                            ],
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            delivery.time,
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
                    );
                  },
                )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}