import 'package:flutter/material.dart';

class VendorNotificationsScreen extends StatelessWidget {
  const VendorNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "id": 1,
        "type": "New Service Request",
        "message":
        "New plumbing request from Amit Sharma at B-201",
        "time": "10 mins ago",
        "icon": Icons.description,
        "color": const Color(0xFF6C5CE7),
        "read": false,
      },
      {
        "id": 2,
        "type": "Job Accepted",
        "message":
        "Your acceptance for C-102 plumbing job confirmed",
        "time": "1 hour ago",
        "icon": Icons.check_circle,
        "color": const Color(0xFF10B981),
        "read": false,
      },
      {
        "id": 3,
        "type": "Job Completed",
        "message":
        "Job completed successfully at A-305",
        "time": "2 hours ago",
        "icon": Icons.check_circle,
        "color": const Color(0xFF10B981),
        "read": true,
      },
      {
        "id": 4,
        "type": "Payment Received",
        "message":
        "₹2,500 received from D-404 service",
        "time": "3 hours ago",
        "icon": Icons.currency_rupee,
        "color": const Color(0xFF3B82F6),
        "read": true,
      },
      {
        "id": 5,
        "type": "Resident Feedback",
        "message":
        "Meera Patel gave you 5-star rating",
        "time": "5 hours ago",
        "icon": Icons.star,
        "color": const Color(0xFFF59E0B),
        "read": true,
      },
    ];

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 30,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  40,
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
                        Colors.white,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Notifications',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Stay updated with alerts',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(
                    24),
                child: Column(
                  children:
                  notifications.map(
                        (notification) {
                      final bool read =
                      notification[
                      'read'] as bool;

                      final Color color =
                      notification[
                      'color'] as Color;

                      return Padding(
                        padding:
                        const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child:
                        Container(
                          width:
                          double.infinity,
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
                              color: read
                                  ? const Color(
                                  0xFFE5E7EB)
                                  : const Color(
                                  0xFF6C5CE7),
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
                                    0, 2),
                              ),
                            ],
                          ),
                          child:
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Container(
                                width:
                                40,
                                height:
                                40,
                                decoration:
                                BoxDecoration(
                                  color: color
                                      .withOpacity(
                                      0.15),
                                  borderRadius:
                                  BorderRadius.circular(
                                      12),
                                ),
                                child:
                                Icon(
                                  notification[
                                  'icon']
                                  as IconData,
                                  color:
                                  color,
                                  size:
                                  20,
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
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child:
                                          Text(
                                            notification['type']
                                                .toString(),
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                  0xFF1F2937),
                                              fontSize:
                                              16,
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                        ),

                                        if (!read)
                                          Container(
                                            width:
                                            8,
                                            height:
                                            8,
                                            decoration:
                                            const BoxDecoration(
                                              color:
                                              Color(
                                                  0xFF6C5CE7),
                                              shape:
                                              BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),

                                    const SizedBox(
                                        height:
                                        6),

                                    Text(
                                      notification[
                                      'message']
                                          .toString(),
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                            0xFF6B7280),
                                        fontSize:
                                        13,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                        10),

                                    Row(
                                      children: [
                                        const Icon(
                                          Icons
                                              .access_time,
                                          size:
                                          14,
                                          color:
                                          Color(
                                              0xFF9CA3AF),
                                        ),
                                        const SizedBox(
                                            width:
                                            4),
                                        Text(
                                          notification[
                                          'time']
                                              .toString(),
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF9CA3AF),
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
                        ),
                      );
                    },
                  ).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}