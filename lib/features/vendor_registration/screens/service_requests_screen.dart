import 'package:flutter/material.dart';

class ServiceRequestsScreen extends StatefulWidget {
  const ServiceRequestsScreen({super.key});

  @override
  State<ServiceRequestsScreen> createState() =>
      _ServiceRequestsScreenState();
}

class _ServiceRequestsScreenState
    extends State<ServiceRequestsScreen> {
  String activeTab = 'pending';

  final TextEditingController searchController =
  TextEditingController();

  final List<Map<String, dynamic>> requests = [
    {
      "id": 1,
      "residentName": "Amit Sharma",
      "apartment":
      "Green Valley Residency",
      "flatNumber": "B-201",
      "serviceType": "Plumbing",
      "issue":
      "Kitchen sink leakage, water dripping continuously",
      "requestedDate":
      "2024-06-08",
      "priority": "high",
      "status": "pending",
    },
    {
      "id": 2,
      "residentName": "Priya Patel",
      "apartment":
      "Green Valley Residency",
      "flatNumber": "A-305",
      "serviceType": "Plumbing",
      "issue":
      "Bathroom tap not working properly",
      "requestedDate":
      "2024-06-08",
      "priority": "medium",
      "status": "pending",
    },
    {
      "id": 3,
      "residentName":
      "Rajesh Kumar",
      "apartment":
      "Green Valley Residency",
      "flatNumber": "C-102",
      "serviceType": "Plumbing",
      "issue":
      "Toilet flush issue",
      "requestedDate":
      "2024-06-07",
      "priority": "low",
      "status": "accepted",
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>>
  get filteredRequests {
    return requests.where((request) {
      final matchesStatus =
          request['status'] ==
              activeTab;

      final search =
      searchController.text
          .toLowerCase();

      final matchesSearch =
          search.isEmpty ||
              request['residentName']
                  .toString()
                  .toLowerCase()
                  .contains(search) ||
              request['serviceType']
                  .toString()
                  .toLowerCase()
                  .contains(search);

      return matchesStatus &&
          matchesSearch;
    }).toList();
  }

  Color priorityColor(
      String priority) {
    switch (priority) {
      case 'high':
        return const Color(
            0xFFEF4444);
      case 'medium':
        return const Color(
            0xFFF59E0B);
      default:
        return const Color(
            0xFF3B82F6);
    }
  }

  Color priorityBgColor(
      String priority) {
    switch (priority) {
      case 'high':
        return const Color(
            0xFFFEE2E2);
      case 'medium':
        return const Color(
            0xFFFEF3C7);
      default:
        return const Color(
            0xFFDBEAFE);
    }
  }

  String capitalize(
      String value) {
    return value[0]
        .toUpperCase() +
        value.substring(1);
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child:
        SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 30,
          ),
          child: Column(
            children: [
              Container(
                width:
                double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
                  24,
                  20,
                  24,
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment
                        .topLeft,
                    end: Alignment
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
                    TextButton.icon(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      icon: const Icon(
                        Icons
                            .arrow_back,
                        color:
                        Colors.white,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color:
                          Colors
                              .white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Service Requests',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Manage your service requests',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets
                    .all(24),
                child: Column(
                  children: [
                    Container(
                      padding:
                      const EdgeInsets
                          .all(4),
                      decoration:
                      BoxDecoration(
                        color:
                        Colors.white,
                        borderRadius:
                        BorderRadius.circular(
                            12),
                        border:
                        Border.all(
                          color: const Color(
                              0xFFE5E7EB),
                        ),
                      ),
                      child: Row(
                        children: [
                          for (final tab in [
                            'pending',
                            'accepted',
                            'rejected'
                          ])
                            Expanded(
                              child:
                              GestureDetector(
                                onTap:
                                    () {
                                  setState(
                                        () {
                                      activeTab =
                                          tab;
                                    },
                                  );
                                },
                                child:
                                Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical:
                                    10,
                                  ),
                                  decoration:
                                  BoxDecoration(
                                    color: activeTab ==
                                        tab
                                        ? const Color(
                                        0xFF6C5CE7)
                                        : Colors.transparent,
                                    borderRadius:
                                    BorderRadius.circular(
                                        10),
                                  ),
                                  child:
                                  Text(
                                    capitalize(
                                        tab),
                                    textAlign:
                                    TextAlign.center,
                                    style:
                                    TextStyle(
                                      color: activeTab ==
                                          tab
                                          ? Colors.white
                                          : const Color(
                                          0xFF6B7280),
                                      fontSize:
                                      13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    TextField(
                      controller:
                      searchController,
                      onChanged:
                          (_) {
                        setState(
                                () {});
                      },
                      decoration:
                      InputDecoration(
                        hintText:
                        'Search requests...',
                        prefixIcon:
                        const Icon(
                          Icons.search,
                          color: Color(
                              0xFF9CA3AF),
                        ),
                        filled: true,
                        fillColor:
                        Colors.white,
                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              12),
                          borderSide:
                          const BorderSide(
                            color: Color(
                                0xFFE5E7EB),
                          ),
                        ),
                        enabledBorder:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              12),
                          borderSide:
                          const BorderSide(
                            color: Color(
                                0xFFE5E7EB),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    ...filteredRequests
                        .map(
                          (request) =>
                          Padding(
                            padding:
                            const EdgeInsets.only(
                              bottom:
                              12,
                            ),
                            child:
                            Container(
                              padding:
                              const EdgeInsets.all(
                                  16),
                              decoration:
                              BoxDecoration(
                                color:
                                Colors.white,
                                borderRadius:
                                BorderRadius.circular(
                                    16),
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
                                        0.05),
                                    blurRadius:
                                    8,
                                    offset:
                                    const Offset(
                                        0,
                                        2),
                                  ),
                                ],
                              ),
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child:
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              request['residentName'],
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
                                            const SizedBox(
                                                height:
                                                4),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.location_on,
                                                  size:
                                                  14,
                                                  color:
                                                  Color(0xFF6B7280),
                                                ),
                                                const SizedBox(
                                                    width:
                                                    4),
                                                Text(
                                                  request['flatNumber'],
                                                  style:
                                                  const TextStyle(
                                                    color:
                                                    Color(0xFF6B7280),
                                                    fontSize:
                                                    12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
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
                                          priorityBgColor(
                                            request[
                                            'priority'],
                                          ),
                                          borderRadius:
                                          BorderRadius.circular(
                                              20),
                                        ),
                                        child:
                                        Text(
                                          capitalize(
                                            request[
                                            'priority'],
                                          ),
                                          style:
                                          TextStyle(
                                            color:
                                            priorityColor(
                                              request[
                                              'priority'],
                                            ),
                                            fontSize:
                                            11,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height:
                                      12),

                                  const Text(
                                    'Service Type',
                                    style:
                                    TextStyle(
                                      color:
                                      Color(
                                          0xFF6B7280),
                                      fontSize:
                                      12,
                                    ),
                                  ),

                                  Text(
                                    request[
                                    'serviceType'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                          0xFF1F2937),
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      10),

                                  const Text(
                                    'Issue Description',
                                    style:
                                    TextStyle(
                                      color:
                                      Color(
                                          0xFF6B7280),
                                      fontSize:
                                      12,
                                    ),
                                  ),

                                  Text(
                                    request[
                                    'issue'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                          0xFF1F2937),
                                      fontSize:
                                      13,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      12),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons
                                            .calendar_month,
                                        size:
                                        14,
                                        color:
                                        Color(
                                            0xFF6B7280),
                                      ),
                                      const SizedBox(
                                          width:
                                          4),
                                      Text(
                                        'Requested: ${request['requestedDate']}',
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF6B7280),
                                          fontSize:
                                          12,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height:
                                      16),

                                  if (activeTab ==
                                      'pending')
                                    Row(
                                      children: [
                                        Expanded(
                                          child:
                                          ElevatedButton(
                                            onPressed:
                                                () {
                                              Navigator.pushNamed(
                                                context,
                                                '/request-details',
                                              );
                                            },
                                            style:
                                            ElevatedButton.styleFrom(
                                              backgroundColor:
                                              const Color(
                                                  0xFF6C5CE7),
                                              foregroundColor:
                                              Colors.white,
                                            ),
                                            child:
                                            const Text(
                                              'Accept',
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                            width:
                                            8),
                                        Expanded(
                                          child:
                                          OutlinedButton(
                                            onPressed:
                                                () {},
                                            style:
                                            OutlinedButton.styleFrom(
                                              side:
                                              const BorderSide(
                                                color: Color(
                                                    0xFFEF4444),
                                              ),
                                            ),
                                            child:
                                            const Text(
                                              'Reject',
                                              style:
                                              TextStyle(
                                                color:
                                                Color(
                                                    0xFFEF4444),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                  if (activeTab ==
                                      'accepted')
                                    SizedBox(
                                      width: double
                                          .infinity,
                                      child:
                                      ElevatedButton(
                                        onPressed:
                                            () {
                                          Navigator.pushNamed(
                                            context,
                                            '/request-details',
                                          );
                                        },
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
                                        ),
                                        child:
                                        const Text(
                                          'View Details',
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                    )
                        .toList(),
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