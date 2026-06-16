import 'package:flutter/material.dart';
import '../widgets/bottom_navigation_widget.dart';
class ResidentDashboardScreen extends StatefulWidget {
  const ResidentDashboardScreen({super.key});

  @override
  State<ResidentDashboardScreen> createState() =>
      _ResidentDashboardScreenState();
}

class _ResidentDashboardScreenState
    extends State<ResidentDashboardScreen> {
  final List<Map<String, dynamic>> stats = [
    {
      'label': 'Maintenance Due',
      'value': '₹2,500',
      'icon': Icons.currency_rupee,
      'color': Color(0xFFEF4444),
      'bgColor': Color(0xFFFEE2E2),
      'route': '/resident-maintenance',
    },
    {
      'label': 'Visitors Waiting',
      'value': '2',
      'icon': Icons.people,
      'color': Color(0xFFF59E0B),
      'bgColor': Color(0xFFFEF3C7),
      'route': '/visitor-approval',
    },
    {
      'label': 'Open Complaints',
      'value': '1',
      'icon': Icons.error_outline,
      'color': Color(0xFF6C5CE7),
      'bgColor': Color(0xFFEEF2FF),
      'route': '/resident-complaints',
    },
    {
      'label': 'Upcoming Events',
      'value': '3',
      'icon': Icons.calendar_month,
      'color': Color(0xFF10B981),
      'bgColor': Color(0xFFD1FAE5),
      'route': '/resident-events',
    },
  ];

  final List<Map<String, dynamic>> quickActions = [
    {
      'label': 'Approve Visitor',
      'icon': Icons.how_to_reg,
      'route': '/visitor-approval',
    },
    {
      'label': 'Book Service',
      'icon': Icons.handyman,
      'route': '/book-service',
    },
    {
      'label': 'Raise Complaint',
      'icon': Icons.message,
      'route': '/create-complaint',
    },
  ];

  final List<Map<String, dynamic>> recentNotices = [
    {
      'title': 'Society Meeting',
      'description':
      'Monthly meeting scheduled for June 15th',
      'date': '2 days ago',
      'priority': 'important',
    },
    {
      'title': 'Water Supply Timing',
      'description':
      'Water will be available from 6 AM to 9 AM',
      'date': '1 week ago',
      'priority': 'normal',
    },
  ];

  final List<Map<String, dynamic>> upcomingEvents = [
    {
      'title': 'Holi Celebration',
      'host': 'Community Event',
      'date': 'Mar 15, 2024',
      'time': '5:00 PM',
    },
    {
      'title': 'Yoga Session',
      'host': 'Wellness Club',
      'date': 'Every Sunday',
      'time': '7:00 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      bottomNavigationBar: BottomNavigationWidget(
        activeTab: 'home',
        onTabChange: (tab) {
          switch (tab) {
            case 'home':
              break;

            case 'services':
              Navigator.pushNamed(
                context,
                '/services-home',
              );
              break;

            case 'events':
              Navigator.pushNamed(
                context,
                '/resident-events',
              );
              break;

            case 'notices':
              Navigator.pushNamed(
                context,
                '/resident-notices',
              );
              break;

            case 'profile':
              Navigator.pushNamed(
                context,
                '/resident-profile',
              );
              break;
          }
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  80,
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
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome,',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Mohan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: const [
                        Icon(
                          Icons.apartment,
                          size: 16,
                          color: Colors.white70,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Green Valley Residency',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: const [
                        Icon(
                          Icons.home,
                          size: 16,
                          color: Colors.white70,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Flat A101',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -48),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    itemCount: stats.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.2,
                    ),
                    itemBuilder:
                        (context, index) {
                      final stat =
                      stats[index];

                      return InkWell(
                        borderRadius:
                        BorderRadius.circular(
                            16),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            stat['route'],
                          );
                        },
                        child: Container(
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
                            boxShadow: const [
                              BoxShadow(
                                color:
                                Color.fromRGBO(
                                  0,
                                  0,
                                  0,
                                  0.10,
                                ),
                                blurRadius:
                                10,
                                offset:
                                Offset(
                                    0,
                                    4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration:
                                BoxDecoration(
                                  color: stat[
                                  'bgColor'],
                                  borderRadius:
                                  BorderRadius.circular(
                                      12),
                                ),
                                child: Icon(
                                  stat[
                                  'icon'],
                                  color: stat[
                                  'color'],
                                ),
                              ),
                              const Spacer(),
                              Text(
                                stat['label'],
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
                              const SizedBox(
                                  height:
                                  4),
                              Text(
                                stat['value'],
                                style:
                                const TextStyle(
                                  color:
                                  Color(
                                    0xFF1F2937,
                                  ),
                                  fontSize:
                                  18,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                        FontWeight.w600,
                        color:
                        Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 16),

                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      quickActions.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                        3,
                        crossAxisSpacing:
                        12,
                        mainAxisSpacing:
                        12,
                        childAspectRatio:
                        0.9,
                      ),
                      itemBuilder:
                          (context, index) {
                        final action =
                        quickActions[
                        index];

                        return InkWell(
                          borderRadius:
                          BorderRadius.circular(
                              12),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              action[
                              'route'],
                            );
                          },
                          child: Container(
                            padding:
                            const EdgeInsets
                                .all(12),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white,
                              borderRadius:
                              BorderRadius.circular(
                                  12),
                              border:
                              Border.all(
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Container(
                                  width:
                                  48,
                                  height:
                                  48,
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
                                    action[
                                    'icon'],
                                    color:
                                    const Color(
                                      0xFF6C5CE7,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    8),
                                Text(
                                  action[
                                  'label'],
                                  textAlign:
                                  TextAlign.center,
                                  style:
                                  const TextStyle(
                                    fontSize:
                                    12,
                                    color:
                                    Color(
                                      0xFF1F2937,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        const Text(
                          'Recent Notices',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.w600,
                            color:
                            Color(
                              0xFF1F2937,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/notices',
                            );
                          },
                          icon: const Text(
                              'View All'),
                          label: const Icon(
                            Icons
                                .chevron_right,
                            size: 18,
                          ),
                        ),
                      ],
                    ),

                    ...recentNotices.map(
                          (notice) =>
                          Container(
                            margin:
                            const EdgeInsets
                                .only(
                              bottom: 12,
                            ),
                            child:
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/notice-details',
                                  arguments:
                                  notice,
                                );
                              },
                              child:
                              Container(
                                padding:
                                const EdgeInsets
                                    .all(
                                    16),
                                decoration:
                                BoxDecoration(
                                  color: Colors
                                      .white,
                                  borderRadius:
                                  BorderRadius.circular(
                                      12),
                                  border:
                                  Border.all(
                                    color:
                                    const Color(
                                        0xFFE5E7EB),
                                  ),
                                ),
                                child:
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child:
                                          Text(
                                            notice[
                                            'title'],
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(0xFF1F2937),
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                          const EdgeInsets.symmetric(
                                            horizontal:
                                            8,
                                            vertical:
                                            4,
                                          ),
                                          decoration:
                                          BoxDecoration(
                                            color: notice['priority'] ==
                                                'important'
                                                ? const Color(0xFFFEF3C7)
                                                : const Color(0xFFEEF2FF),
                                            borderRadius:
                                            BorderRadius.circular(
                                                8),
                                          ),
                                          child:
                                          Text(
                                            notice['priority'] ==
                                                'important'
                                                ? 'Important'
                                                : 'Normal',
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                        height:
                                        8),
                                    Text(
                                      notice[
                                      'description'],
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF6B7280,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                        height:
                                        8),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons
                                              .notifications,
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
                                          notice[
                                          'date'],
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
                              ),
                            ),
                          ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        const Text(
                          'Upcoming Events',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.w600,
                            color:
                            Color(
                              0xFF1F2937,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/events',
                            );
                          },
                          icon: const Text(
                              'View All'),
                          label: const Icon(
                            Icons
                                .chevron_right,
                            size: 18,
                          ),
                        ),
                      ],
                    ),

                    ...upcomingEvents.map(
                          (event) =>
                          Container(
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
                                  12),
                              border:
                              Border.all(
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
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
                                  const Icon(
                                    Icons
                                        .calendar_month,
                                    color: Color(
                                        0xFF6C5CE7),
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
                                      Text(
                                        event[
                                        'title'],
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
                                        event[
                                        'host'],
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
                                      Text(
                                        '${event['date']} • ${event['time']}',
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
                                ),
                              ],
                            ),
                          ),
                    ),

                    const SizedBox(height: 30),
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