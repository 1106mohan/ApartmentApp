import 'package:flutter/material.dart';

class EarningsDashboardScreen extends StatefulWidget {
  const EarningsDashboardScreen({super.key});

  @override
  State<EarningsDashboardScreen> createState() =>
      _EarningsDashboardScreenState();
}

class _EarningsDashboardScreenState
    extends State<EarningsDashboardScreen> {
  final List<Map<String, dynamic>> earningsData = [
    {
      "period": "Today",
      "amount": "₹2,500",
      "icon": Icons.currency_rupee,
      "color": Color(0xFF10B981),
    },
    {
      "period": "This Week",
      "amount": "₹12,000",
      "icon": Icons.calendar_month,
      "color": Color(0xFF3B82F6),
    },
    {
      "period": "This Month",
      "amount": "₹45,000",
      "icon": Icons.trending_up,
      "color": Color(0xFF6C5CE7),
    },
    {
      "period": "This Year",
      "amount": "₹5,40,000",
      "icon": Icons.trending_up,
      "color": Color(0xFFF59E0B),
    },
  ];

  final List<Map<String, dynamic>> monthlyData = [
    {"month": "Jan", "amount": 42000},
    {"month": "Feb", "amount": 38000},
    {"month": "Mar", "amount": 51000},
    {"month": "Apr", "amount": 47000},
    {"month": "May", "amount": 53000},
    {"month": "Jun", "amount": 45000},
  ];

  double get maxAmount {
    return monthlyData
        .map((e) => e['amount'] as int)
        .reduce((a, b) => a > b ? a : b)
        .toDouble();
  }

  Widget buildEarningCard(
      Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
              0.05,
            ),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color:
              (item['color'] as Color)
                  .withOpacity(0.15),
              borderRadius:
              BorderRadius.circular(
                  12),
            ),
            child: Icon(
              item['icon'],
              color: item['color'],
              size: 20,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            item['amount'],
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 22,
              fontWeight:
              FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            item['period'],
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBarChart() {
    return SizedBox(
      height: 180,
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.end,
        children: monthlyData.map((data) {
          final double height =
              ((data['amount'] as int) /
                  maxAmount) *
                  120;

          return Expanded(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.end,
              children: [
                Container(
                  height: height,
                  margin:
                  const EdgeInsets.symmetric(
                    horizontal: 4,
                  ),
                  decoration:
                  const BoxDecoration(
                    gradient:
                    LinearGradient(
                      begin: Alignment
                          .bottomCenter,
                      end: Alignment
                          .topCenter,
                      colors: [
                        Color(
                            0xFF6C5CE7),
                        Color(
                            0xFF8B7AE7),
                      ],
                    ),
                    borderRadius:
                    BorderRadius.only(
                      topLeft:
                      Radius.circular(
                          8),
                      topRight:
                      Radius.circular(
                          8),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  data['month'],
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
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
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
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
                      'Earnings',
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
                      'Track your income',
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
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      earningsData.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing:
                        12,
                        mainAxisSpacing:
                        12,
                        childAspectRatio:
                        1.2,
                      ),
                      itemBuilder:
                          (context, index) {
                        return buildEarningCard(
                          earningsData[
                          index],
                        );
                      },
                    ),

                    const SizedBox(
                        height: 16),

                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets
                          .all(16),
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
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              const Text(
                                'Revenue Trend',
                                style:
                                TextStyle(
                                  color: Color(
                                      0xFF1F2937),
                                  fontSize:
                                  18,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),

                              TextButton.icon(
                                onPressed:
                                    () {
                                  Navigator.pushNamed(
                                    context,
                                    '/transaction-history',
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
                                      0xFF6C5CE7),
                                ),
                                label:
                                const Text(
                                  'View All',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF6C5CE7),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height: 20),

                          buildBarChart(),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets
                          .all(16),
                      decoration:
                      BoxDecoration(
                        gradient:
                        const LinearGradient(
                          colors: [
                            Color(
                                0xFF6C5CE7),
                            Color(
                                0xFF8B7AE7),
                          ],
                        ),
                        borderRadius:
                        BorderRadius
                            .circular(
                            16),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: const [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              Text(
                                'Total Earnings',
                                style:
                                TextStyle(
                                  color: Colors
                                      .white,
                                  fontSize:
                                  18,
                                ),
                              ),
                              Icon(
                                Icons
                                    .trending_up,
                                color: Colors
                                    .white,
                              ),
                            ],
                          ),
                          SizedBox(
                              height: 12),
                          Text(
                            '₹5,40,000',
                            style:
                            TextStyle(
                              color: Colors
                                  .white,
                              fontSize:
                              32,
                              fontWeight:
                              FontWeight
                                  .w700,
                            ),
                          ),
                          SizedBox(
                              height: 4),
                          Text(
                            'Year to Date',
                            style:
                            TextStyle(
                              color: Colors
                                  .white70,
                            ),
                          ),
                        ],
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