import 'package:flutter/material.dart';
import 'widgets/vendor_bottom_nav.dart';
class VendorDashboardScreen extends StatelessWidget {
  const VendorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        "label": "Pending Requests",
        "value": "12",
        "icon": Icons.description,
        "color": const Color(0xFFF59E0B),
      },
      {
        "label": "Accepted Jobs",
        "value": "8",
        "icon": Icons.work,
        "color": const Color(0xFF6C5CE7),
      },
      {
        "label": "Completed Jobs",
        "value": "125",
        "icon": Icons.check_circle,
        "color": const Color(0xFF10B981),
      },
      {
        "label": "Monthly Earnings",
        "value": "₹45,000",
        "icon": Icons.currency_rupee,
        "color": const Color(0xFF3B82F6),
      },
      {
        "label": "Average Rating",
        "value": "4.8",
        "icon": Icons.star,
        "color": const Color(0xFFF59E0B),
      },
    ];

    final quickActions = [
      {
        "label": "View Requests",
        "icon": Icons.visibility,
        "route": "/service-requests",
      },
      {
        "label": "Active Jobs",
        "icon": Icons.work,
        "route": "/active-jobs",
      },
      {
        "label": "Completed Jobs",
        "icon": Icons.check_circle,
        "route": "/completed-jobs",
      },
      {
        "label": "Earnings",
        "icon": Icons.currency_rupee,
        "route": "/earnings-dashboard",
      },
    ];

    final recentActivities = [
      {
        "title": "New service request",
        "description":
        "Plumbing issue at B-201",
        "time": "10 mins ago",
        "status": "pending",
      },
      {
        "title": "Job accepted",
        "description":
        "Electrical work at A-305",
        "time": "1 hour ago",
        "status": "accepted",
      },
      {
        "title": "Job completed",
        "description":
        "Cleaning service at C-102",
        "time": "2 hours ago",
        "status": "completed",
      },
      {
        "title": "Payment received",
        "description":
        "₹2,500 from D-404",
        "time": "3 hours ago",
        "status": "payment",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      bottomNavigationBar: const VendorBottomNav(
        currentIndex: 0,
      ),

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
                  100,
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
                  borderRadius:
                  BorderRadius.only(
                    bottomLeft:
                    Radius.circular(
                        30),
                    bottomRight:
                    Radius.circular(
                        30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    const Text(
                      'Welcome',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(
                        height: 4),
                    const Text(
                      'Ravi Plumbing Services',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                        height: 12),
                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration:
                      BoxDecoration(
                        color: Colors.white
                            .withOpacity(
                            0.2),
                        borderRadius:
                        BorderRadius.circular(
                            30),
                      ),
                      child: const Text(
                        'Vendor Type: Plumber',
                        style:
                        TextStyle(
                          color:
                          Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset:
                const Offset(0, -70),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        itemCount:
                        stats.length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                          2,
                          crossAxisSpacing:
                          12,
                          mainAxisSpacing:
                          12,
                          childAspectRatio:
                          1.2,
                        ),
                        itemBuilder:
                            (context,
                            index) {
                          final stat =
                          stats[index];

                          return Container(
                            padding:
                            const EdgeInsets.all(
                                16),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white,
                              borderRadius:
                              BorderRadius.circular(
                                  20),
                              border:
                              Border.all(
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors
                                      .black
                                      .withOpacity(
                                      0.08),
                                  blurRadius:
                                  12,
                                  offset:
                                  const Offset(
                                      0,
                                      3),
                                ),
                              ],
                            ),
                            child:
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width:
                                  40,
                                  height:
                                  40,
                                  decoration:
                                  BoxDecoration(
                                    color: (stat['color']
                                    as Color)
                                        .withOpacity(
                                        0.15),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child:
                                  Icon(
                                    stat['icon']
                                    as IconData,
                                    color: stat[
                                    'color']
                                    as Color,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  stat['value']
                                      .toString(),
                                  style:
                                  const TextStyle(
                                    fontSize:
                                    22,
                                    fontWeight:
                                    FontWeight
                                        .w700,
                                    color:
                                    Color(
                                        0xFF1F2937),
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    4),
                                Text(
                                  stat['label']
                                      .toString(),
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
                          );
                        },
                      ),

                      const SizedBox(
                          height: 20),

                      const Align(
                        alignment:
                        Alignment
                            .centerLeft,
                        child: Text(
                          'Quick Actions',
                          style:
                          TextStyle(
                            color: Color(
                                0xFF1F2937),
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .w600,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      GridView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        itemCount:
                        quickActions
                            .length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                          2,
                          crossAxisSpacing:
                          12,
                          mainAxisSpacing:
                          12,
                          childAspectRatio:
                          1.2,
                        ),
                        itemBuilder:
                            (context,
                            index) {
                          final action =
                          quickActions[
                          index];

                          return InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                action['route']
                                    .toString(),
                              );
                            },
                            borderRadius:
                            BorderRadius.circular(
                                16),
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
                              ),
                              child:
                              Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width:
                                    50,
                                    height:
                                    50,
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                          0xFFEEF2FF),
                                      borderRadius:
                                      BorderRadius.circular(
                                          12),
                                    ),
                                    child:
                                    Icon(
                                      action['icon']
                                      as IconData,
                                      color:
                                      const Color(
                                          0xFF6C5CE7),
                                    ),
                                  ),
                                  const SizedBox(
                                      height:
                                      10),
                                  Text(
                                    action[
                                    'label']
                                        .toString(),
                                    textAlign:
                                    TextAlign.center,
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                          0xFF1F2937),
                                      fontSize:
                                      13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                          height: 20),

                      const Align(
                        alignment:
                        Alignment
                            .centerLeft,
                        child: Text(
                          'Recent Activity',
                          style:
                          TextStyle(
                            color: Color(
                                0xFF1F2937),
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .w600,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      ...recentActivities
                          .map(
                            (activity) =>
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
                                ),
                                child:
                                Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child:
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            activity[
                                            'title']!,
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                  0xFF1F2937),
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(
                                              height:
                                              4),
                                          Text(
                                            activity[
                                            'description']!,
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
                                                    0xFF9CA3AF),
                                              ),
                                              const SizedBox(
                                                  width:
                                                  4),
                                              Text(
                                                activity[
                                                'time']!,
                                                style:
                                                const TextStyle(
                                                  color:
                                                  Color(
                                                      0xFF9CA3AF),
                                                  fontSize:
                                                  11,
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
                                        color: activity['status'] ==
                                            'pending'
                                            ? const Color(
                                            0xFFFEF3C7)
                                            : activity['status'] ==
                                            'accepted'
                                            ? const Color(
                                            0xFFDBEAFE)
                                            : activity['status'] ==
                                            'completed'
                                            ? const Color(
                                            0xFFD1FAE5)
                                            : const Color(
                                            0xFFEEF2FF),
                                        borderRadius:
                                        BorderRadius.circular(
                                            20),
                                      ),
                                      child:
                                      Text(
                                        activity['status'] ==
                                            'payment'
                                            ? 'Payment'
                                            : activity['status']!
                                            .substring(
                                            0,
                                            1)
                                            .toUpperCase() +
                                            activity['status']!
                                                .substring(
                                                1),
                                        style:
                                        TextStyle(
                                          fontSize:
                                          11,
                                          color: activity['status'] ==
                                              'pending'
                                              ? const Color(
                                              0xFFF59E0B)
                                              : activity['status'] ==
                                              'accepted'
                                              ? const Color(
                                              0xFF3B82F6)
                                              : activity['status'] ==
                                              'completed'
                                              ? const Color(
                                              0xFF10B981)
                                              : const Color(
                                              0xFF6C5CE7),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}