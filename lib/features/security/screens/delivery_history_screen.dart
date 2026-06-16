import 'package:flutter/material.dart';

class DeliveryModel {
  final int id;
  final String partner;
  final String flat;
  final String time;
  final String status;

  const DeliveryModel({
    required this.id,
    required this.partner,
    required this.flat,
    required this.time,
    required this.status,
  });
}

class DeliveryHistoryScreen extends StatefulWidget {
  const DeliveryHistoryScreen({super.key});

  @override
  State<DeliveryHistoryScreen> createState() =>
      _DeliveryHistoryScreenState();
}

class _DeliveryHistoryScreenState
    extends State<DeliveryHistoryScreen> {
  final List<DeliveryModel> deliveries = const [
    DeliveryModel(
      id: 1,
      partner: 'Amazon',
      flat: 'A101',
      time: '10:30 AM',
      status: 'delivered',
    ),
    DeliveryModel(
      id: 2,
      partner: 'Swiggy',
      flat: 'B205',
      time: '11:45 AM',
      status: 'delivered',
    ),
    DeliveryModel(
      id: 3,
      partner: 'Flipkart',
      flat: 'C102',
      time: '1:00 PM',
      status: 'delivered',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                24,
                16,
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
                    borderRadius:
                    BorderRadius.circular(8),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: Row(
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
                              color:
                              Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Delivery History',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'All deliveries today',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  24,
                ),
                itemCount: deliveries.length,
                itemBuilder:
                    (context, index) {
                  final delivery =
                  deliveries[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 12,
                    ),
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
                          Color(0x0A000000),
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
                          mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                        0xFFEEF2FF,
                                      ),
                                      borderRadius:
                                      BorderRadius.circular(
                                        12,
                                      ),
                                    ),
                                    child:
                                    const Icon(
                                      Icons
                                          .inventory_2_outlined,
                                      color:
                                      Color(
                                        0xFF6C5CE7,
                                      ),
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Expanded(
                                    child:
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          delivery
                                              .partner,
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
                                          4,
                                        ),
                                        Text(
                                          delivery
                                              .flat,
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
                                      ],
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
                              child:
                              const Text(
                                'Delivered',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                    0xFF065F46,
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
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          'Delivered Time: ${delivery.time}',
                          style:
                          const TextStyle(
                            color:
                            Color(
                              0xFF9CA3AF,
                            ),
                            fontSize: 12,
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