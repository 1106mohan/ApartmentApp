import 'package:flutter/material.dart';
import 'package:apartment_hub/features/security/widgets/security_bottom_navigation.dart';
class DashboardStat {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color backgroundColor;

  const DashboardStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });
}

class QuickActionItem {
  final String label;
  final IconData icon;
  final Color color;
  final String route;

  const QuickActionItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.route,
  });

}

class RecentActivity {
  final int id;
  final String visitor;
  final String flat;
  final String purpose;
  final String time;
  final String status;

  const RecentActivity({
    required this.id,
    required this.visitor,
    required this.flat,
    required this.purpose,
    required this.time,
    required this.status,
  });
}

class SecurityDashboardScreen extends StatefulWidget {
  const SecurityDashboardScreen({super.key});

  @override
  State<SecurityDashboardScreen> createState() =>
      _SecurityDashboardScreenState();
}

class _SecurityDashboardScreenState
    extends State<SecurityDashboardScreen> {
  final List<DashboardStat> stats = const [
    DashboardStat(
      label: 'Visitors Today',
      value: '35',
      icon: Icons.groups,
      color: Color(0xFF6C5CE7),
      backgroundColor: Color(0xFFEEF2FF),
    ),
    DashboardStat(
      label: 'Pending Approvals',
      value: '8',
      icon: Icons.access_time,
      color: Color(0xFFF59E0B),
      backgroundColor: Color(0xFFFEF3C7),
    ),
    DashboardStat(
      label: 'Approved Visitors',
      value: '25',
      icon: Icons.check_circle,
      color: Color(0xFF10B981),
      backgroundColor: Color(0xFFD1FAE5),
    ),
    DashboardStat(
      label: 'Rejected Visitors',
      value: '2',
      icon: Icons.cancel,
      color: Color(0xFFEF4444),
      backgroundColor: Color(0xFFFEE2E2),
    ),
    DashboardStat(
      label: 'Deliveries Today',
      value: '15',
      icon: Icons.inventory_2,
      color: Color(0xFF8B5CF6),
      backgroundColor: Color(0xFFEDE9FE),
    ),
    DashboardStat(
      label: 'Pending Parcels',
      value: '12',
      icon: Icons.inventory_2,
      color: Color(0xFF8B5CF6),
      backgroundColor: Color(0xFFEDE9FE),
    ),
  ];

  final List<QuickActionItem> quickActions = const [
    QuickActionItem(
      label: 'New Visitor Entry',
      icon: Icons.person_add,
      color: Color(0xFF6C5CE7),
      route: '/new-visitor-entry',
    ),
    QuickActionItem(
      label: 'New Delivery Entry',
      icon: Icons.add_box,
      color: Color(0xFF10B981),
      route: '/new-delivery-entry',
    ),
    QuickActionItem(
      label: 'Visitor History',
      icon: Icons.history,
      color: Color(0xFFF59E0B),
      route: '/visitor-history',
    ),
    QuickActionItem(
      label: 'Emergency Contacts',
      icon: Icons.phone,
      color: Color(0xFFEF4444),
      route: '/emergency-contacts',
    ),
    QuickActionItem(
      label: 'Parcel Register',
      icon: Icons.inventory,
      color: Color(0xFF8B5CF6),
      route: '/parcel-list',
    ),
  ];

  final List<RecentActivity> recentActivities = const [
    RecentActivity(
      id: 1,
      visitor: 'Rajesh Kumar',
      flat: 'A101',
      purpose: 'Guest',
      time: '10 mins ago',
      status: 'approved',
    ),
    RecentActivity(
      id: 2,
      visitor: 'Swiggy Delivery',
      flat: 'B205',
      purpose: 'Food Delivery',
      time: '25 mins ago',
      status: 'delivered',
    ),
    RecentActivity(
      id: 3,
      visitor: 'Priya Sharma',
      flat: 'C102',
      purpose: 'Maintenance Staff',
      time: '1 hour ago',
      status: 'pending',
    ),
  ];

  Color _statusBackground(String status) {
    switch (status) {
      case 'approved':
        return const Color(0xFFD1FAE5);
      case 'pending':
        return const Color(0xFFFEF3C7);
      case 'delivered':
        return const Color(0xFFEEF2FF);
      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color _statusTextColor(String status) {
    switch (status) {
      case 'approved':
        return const Color(0xFF065F46);
      case 'pending':
        return const Color(0xFF92400E);
      case 'delivered':
        return const Color(0xFF5B21B6);
      default:
        return const Color(0xFF6B7280);
    }
  }

  String _capitalize(String value) {
    return value[0].toUpperCase() +
        value.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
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
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withOpacity(0.1),
                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),
                          child: const Icon(
                            Icons.apartment,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                'Security Dashboard',
                                style: TextStyle(
                                  color:
                                  Colors.white,
                                  fontSize: 24,
                                  fontWeight:
                                  FontWeight
                                      .w700,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Green Valley Residency',
                                style: TextStyle(
                                  color:
                                  Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white
                            .withOpacity(0.1),
                        borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            'Current Shift',
                            style: TextStyle(
                              color:
                              Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Morning Shift (6:00 AM - 2:00 PM)',
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 16,
                              fontWeight:
                              FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -12),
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
                      childAspectRatio: 1.25,
                    ),
                    itemBuilder: (context, index) {
                      final stat = stats[index];

                      return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            if (stat.label == 'Pending Parcels') {
                              Navigator.pushNamed(
                                context,
                                '/parcel-list',
                              );
                            }
                          },
                          child: Container(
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
                                color: stat
                                    .backgroundColor,
                                borderRadius:
                                BorderRadius.circular(
                                  12,
                                ),
                              ),
                              child: Icon(
                                stat.icon,
                                color:
                                stat.color,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              stat.value,
                              style:
                              const TextStyle(
                                fontSize: 22,
                                fontWeight:
                                FontWeight
                                    .w700,
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              stat.label,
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
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      quickActions.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing:
                        12,
                        mainAxisSpacing:
                        12,
                        childAspectRatio:
                        1.15,
                      ),
                      itemBuilder:
                          (context, index) {
                        final action =
                        quickActions[
                        index];

                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              action.route,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width:
                                  48,
                                  height:
                                  48,
                                  decoration:
                                  BoxDecoration(
                                    color: action
                                        .color
                                        .withOpacity(
                                      0.15,
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(
                                      12,
                                    ),
                                  ),
                                  child:
                                  Icon(
                                    action
                                        .icon,
                                    color:
                                    action
                                        .color,
                                  ),
                                ),
                                const SizedBox(
                                  height:
                                  12,
                                ),
                                Text(
                                  action
                                      .label,
                                  textAlign:
                                  TextAlign
                                      .center,
                                  style:
                                  const TextStyle(
                                    color:
                                    Color(
                                      0xFF1F2937,
                                    ),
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
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Recent Activities',
                            style: TextStyle(
                              fontSize:
                              20,
                              fontWeight:
                              FontWeight
                                  .w600,
                              color:
                              Color(
                                0xFF1F2937,
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/visitor-history',
                            );
                          },
                          child: const Text(
                            'View All',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    ...recentActivities.map(
                          (activity) {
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
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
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
                                          activity
                                              .visitor,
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
                                          '${activity.flat} • ${activity.purpose}',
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
                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal:
                                      8,
                                      vertical:
                                      4,
                                    ),
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      _statusBackground(
                                        activity
                                            .status,
                                      ),
                                      borderRadius:
                                      BorderRadius.circular(
                                        8,
                                      ),
                                    ),
                                    child:
                                    Text(
                                      _capitalize(
                                        activity
                                            .status,
                                      ),
                                      style:
                                      TextStyle(
                                        color:
                                        _statusTextColor(
                                          activity
                                              .status,
                                        ),
                                        fontSize:
                                        12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Text(
                                activity.time,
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
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SecurityBottomNavigation(
        activeTab: 'home',
        onTabChange: (tab) {
          switch (tab) {
            case 'home':
              break;

            case 'visitors':
              Navigator.pushNamed(
                context,
                '/pending-approvals',
              );
              break;

            case 'history':
              Navigator.pushNamed(
                context,
                '/visitor-history',
              );
              break;

            case 'profile':
              Navigator.pushNamed(
                context,
                '/security-profile',
              );
              break;
          }
        },
      ),
    );
  }
}