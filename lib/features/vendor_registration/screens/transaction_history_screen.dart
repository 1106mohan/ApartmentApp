import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState
    extends State<TransactionHistoryScreen> {
  String filter = 'month';

  final List<Map<String, dynamic>> transactions = [
    {
      "id": 1,
      "date": "June 8, 2024",
      "resident": "Amit Sharma",
      "apartment": "Green Valley Residency",
      "service": "Plumbing",
      "amount": "₹2,500",
      "status": "Paid",
    },
    {
      "id": 2,
      "date": "June 7, 2024",
      "resident": "Meera Patel",
      "apartment": "Green Valley Residency",
      "service": "Plumbing",
      "amount": "₹3,000",
      "status": "Paid",
    },
    {
      "id": 3,
      "date": "June 6, 2024",
      "resident": "Anil Verma",
      "apartment": "Green Valley Residency",
      "service": "Plumbing",
      "amount": "₹1,800",
      "status": "Paid",
    },
    {
      "id": 4,
      "date": "June 5, 2024",
      "resident": "Kavita Sharma",
      "apartment": "Green Valley Residency",
      "service": "Plumbing",
      "amount": "₹2,200",
      "status": "Paid",
    },
  ];

  String capitalize(String text) {
    return text[0].toUpperCase() +
        text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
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
                        Icons.arrow_back,
                        color:
                        Colors.white,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Transaction History',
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
                      'Payment details',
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
                            'today',
                            'week',
                            'month'
                          ])
                            Expanded(
                              child:
                              GestureDetector(
                                onTap:
                                    () {
                                  setState(
                                        () {
                                      filter =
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
                                    color: filter ==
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
                                      color: filter ==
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

                    ...transactions.map(
                          (transaction) =>
                          Padding(
                            padding:
                            const EdgeInsets.only(
                              bottom: 12,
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
                                        0, 2),
                                  ),
                                ],
                              ),
                              child:
                              Column(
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
                                              transaction[
                                              'resident'],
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

                                            const SizedBox(
                                                height:
                                                4),

                                            Text(
                                              transaction[
                                              'apartment'],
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
                                                4),

                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.calendar_month,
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
                                                  transaction[
                                                  'date'],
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
                                          color: const Color(
                                              0xFFD1FAE5),
                                          borderRadius:
                                          BorderRadius.circular(
                                              20),
                                        ),
                                        child:
                                        const Text(
                                          'Paid',
                                          style:
                                          TextStyle(
                                            color:
                                            Color(
                                                0xFF10B981),
                                            fontSize:
                                            12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height:
                                      16),

                                  const Divider(
                                    color: Color(
                                        0xFFE5E7EB),
                                  ),

                                  const SizedBox(
                                      height:
                                      8),

                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Service Type',
                                            style:
                                            TextStyle(
                                              color:
                                              Color(
                                                  0xFF6B7280),
                                              fontSize:
                                              11,
                                            ),
                                          ),
                                          const SizedBox(
                                              height:
                                              4),
                                          Text(
                                            transaction[
                                            'service'],
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                  0xFF1F2937),
                                              fontSize:
                                              14,
                                            ),
                                          ),
                                        ],
                                      ),

                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                        children: [
                                          const Text(
                                            'Amount',
                                            style:
                                            TextStyle(
                                              color:
                                              Color(
                                                  0xFF6B7280),
                                              fontSize:
                                              11,
                                            ),
                                          ),
                                          const SizedBox(
                                              height:
                                              4),
                                          Text(
                                            transaction[
                                            'amount'],
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                  0xFF10B981),
                                              fontSize:
                                              18,
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                    ),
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