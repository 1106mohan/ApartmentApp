import 'package:flutter/material.dart';
import 'package:apartment_hub/features/manager/widgets/manager_bottom_nav.dart';
class ManagerDashboardScreen extends StatelessWidget {
  const ManagerDashboardScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsGrid(),
            _buildAdditionalStats(),
            _buildQuickActions(),
            _buildRecentActivity(),
            _buildUpcomingEvents(),
            const SizedBox(height: 80),
          ],
        ),
      ),

      bottomNavigationBar: const ManagerBottomNav(
        currentIndex: 0,
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF6C5CE7),
            const Color(0xFF5B4CD4),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Ramesh',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.apartment,
                  color: Colors.white.withOpacity(0.8),
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  'Green Valley Residency',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Stats Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final stat = _getStats()[index];
                return _buildStatCard(stat);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(StatItem stat) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(int.parse(stat.bgColor.replaceFirst('#', '0xff'))),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              stat.icon,
              color: Color(int.parse(stat.color.replaceFirst('#', '0xff'))),
              size: 20,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stat.label,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                stat.value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Transform.translate(
        offset: const Offset(0, -48),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: 2,
          itemBuilder: (context, index) {
            final stat = _getStats()[index + 4];
            return _buildStatCard(stat);
          },
        ),
      ),
    );
  }

  Widget _buildAdditionalStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Additional Stats',
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemCount: 2,
            itemBuilder: (context, index) {
              final stat = _getStats()[index + 4];
              return _buildStatCardBordered(stat);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCardBordered(StatItem stat) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(int.parse(stat.bgColor.replaceFirst('#', '0xff'))),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              stat.icon,
              color: Color(int.parse(stat.color.replaceFirst('#', '0xff'))),
              size: 20,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stat.label,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                stat.value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = _getQuickActions();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: actions.length,
            itemBuilder: (context, index) {
              final action = actions[index];
              return _buildActionButton(
                context,
                action,
              );            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context,
      QuickAction action,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          action.screen,
        );
      },      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                action.screen,
              );
            },            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    action.icon,
                    color: const Color(0xFF6C5CE7),
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    action.label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF1F2937),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = _getRecentActivities();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Activity',
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE5E7EB),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: List.generate(
                activities.length,
                    (index) {
                  final activity = activities[index];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Color(int.parse(
                                    activity.color.replaceFirst('#', '0x') +
                                        '26')),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                activity.icon,
                                color: Color(int.parse(
                                    activity.color.replaceFirst('#', '0xff'))),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    activity.action,
                                    style: const TextStyle(
                                      color: Color(0xFF1F2937),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    activity.detail,
                                    style: const TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    activity.time,
                                    style: const TextStyle(
                                      color: Color(0xFF9CA3AF),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (index != activities.length - 1)
                        const Divider(
                          height: 1,
                          color: Color(0xFFF3F4F6),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingEvents() {
    final events = _getUpcomingEvents();
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upcoming Events',
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: List.generate(
              events.length,
                  (index) {
                final event = events[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.calendar_month  ,
                            color: Color(0xFF6C5CE7),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: const TextStyle(
                                  color: Color(0xFF1F2937),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    event.date,
                                    style: const TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    '•',
                                    style: TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    event.time,
                                    style: const TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 14,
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
            ),
          ),
        ],
      ),
    );
  }

  List<StatItem> _getStats() {
    return [
      StatItem(
        label: 'Total Flats',
        value: '200',
        icon:Icons.home,
        color: '#6C5CE7',
        bgColor: '#EEF2FF',
      ),
      StatItem(
        label: 'Occupied',
        value: '180',
        icon:Icons.apartment,
        color: '#10B981',
        bgColor: '#D1FAE5',
      ),
      StatItem(
        label: 'Vacant',
        value: '20',
        icon:Icons.door_front_door,
        color: '#F59E0B',
        bgColor: '#FEF3C7',
      ),
      StatItem(
        label: 'Visitors Today',
        value: '35',
        icon:Icons.people,
        color: '#8B5CF6',
        bgColor: '#EDE9FE',
      ),
      StatItem(
        label: 'Pending Payments',
        value: '15',
        icon:Icons.currency_rupee,
        color: '#EF4444',
        bgColor: '#FEE2E2',
      ),
      StatItem(
        label: 'Open Complaints',
        value: '8',
        icon:Icons.warning_amber_rounded,
        color: '#F59E0B',
        bgColor: '#FEF3C7',
      ),
    ];
  }

  List<QuickAction> _getQuickActions() {
    return [

      QuickAction(
        label: 'Blocks',
        icon: Icons.apartment,
        screen: '/block-management',
      ),

      QuickAction(
        label: 'Flats',
        icon: Icons.home,
        screen: '/flat-management',
      ),

      QuickAction(
        label: 'Residents',
        icon: Icons.people,
        screen: '/resident-management',
      ),

      QuickAction(
        label: 'Security',
        icon: Icons.security,
        screen: '/security-management',
      ),

      QuickAction(
        label: 'Vendors',
        icon: Icons.business,
        screen: '/vendor-management',
      ),

      QuickAction(
        label: 'Bills',
        icon: Icons.receipt_long,
        screen: '/maintenance-dashboard',
      ),

      QuickAction(
        label: 'Payments',
        icon: Icons.payments,
        screen: '/payment-verification',
      ),

      QuickAction(
        label: 'Notice',
        icon: Icons.notifications,
        screen: '/create-notice',
      ),

      QuickAction(
        label: 'Communication',
        icon: Icons.chat,
        screen: '/communication-center',
      ),

    ];
  }

  List<ActivityItem> _getRecentActivities() {
    return [
      ActivityItem(
        action: 'New Resident Registered',
        detail: 'Mohan J - Flat A101',
        time: '10 mins ago',
        icon:Icons.people,
        color: '#10B981',
      ),
      ActivityItem(
        action: 'Payment Verified',
        detail: 'Flat B205 - ₹5,000',
        time: '1 hour ago',
        icon:Icons.check_circle,
        color: '#6C5CE7',
      ),
      ActivityItem(
        action: 'Complaint Created',
        detail: 'Flat C302 - Plumbing Issue',
        time: '2 hours ago',
        icon:Icons.warning_amber_rounded,
        color: '#F59E0B',
      ),
    ];
  }

  List<EventItem> _getUpcomingEvents() {
    return [
      EventItem(
        title: 'Society Meeting',
        date: 'Jun 15, 2024',
        time: '6:00 PM',
      ),
      EventItem(
        title: 'Maintenance Due',
        date: 'Jun 20, 2024',
        time: 'All Day',
      ),
    ];
  }
}

class StatItem {
  final String label;
  final String value;
  final IconData icon;
  final String color;
  final String bgColor;

  StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}

class QuickAction {
  final String label;
  final IconData icon;
  final String screen;

  QuickAction({
    required this.label,
    required this.icon,
    required this.screen,
  });
}

class ActivityItem {
  final String action;
  final String detail;
  final String time;
  final IconData icon;
  final String color;

  ActivityItem({
    required this.action,
    required this.detail,
    required this.time,
    required this.icon,
    required this.color,
  });
}

class EventItem {
  final String title;
  final String date;
  final String time;

  EventItem({
    required this.title,
    required this.date,
    required this.time,
  });
}
