import 'package:flutter/material.dart';

class CommunicationCenterScreen extends StatefulWidget {
  const CommunicationCenterScreen({super.key});

  @override
  State<CommunicationCenterScreen> createState() =>
      _CommunicationCenterScreenState();
}

class _CommunicationCenterScreenState
    extends State<CommunicationCenterScreen> {
  final List<StatItem> stats = [
    StatItem(
      label: "Total Notices",
      value: "48",
      icon: Icons.description_outlined,
      color: const Color(0xFF6C5CE7),
      bgColor: const Color(0xFFEEF2FF),
    ),
    StatItem(
      label: "Active Notices",
      value: "12",
      icon: Icons.notifications_outlined,
      color: const Color(0xFF10B981),
      bgColor: const Color(0xFFD1FAE5),
    ),
    StatItem(
      label: "Emergency Alerts",
      value: "3",
      icon: Icons.warning_amber_rounded,
      color: const Color(0xFFEF4444),
      bgColor: const Color(0xFFFEE2E2),
    ),
    StatItem(
      label: "Unread Notices",
      value: "156",
      icon: Icons.remove_red_eye_outlined,
      color: const Color(0xFFF59E0B),
      bgColor: const Color(0xFFFEF3C7),
    ),
  ];

  final List<QuickActionItem> quickActions = [
    QuickActionItem(
      label: "Create Notice",
      icon: Icons.add,
      color: const Color(0xFF6C5CE7),
      route: '/create-announcement',
    ),
    QuickActionItem(
      label: "Emergency Alert",
      icon: Icons.warning_amber_rounded,
      color: const Color(0xFFEF4444),
      route: '/emergency-alert',
    ),
    QuickActionItem(
      label: "Delivery Reports",
      icon: Icons.bar_chart,
      color: const Color(0xFF10B981),
      route: '/delivery-reports',
    ),
    QuickActionItem(
      label: "Scheduled Messages",
      icon: Icons.calendar_month_outlined,
      color: const Color(0xFFF59E0B),
      route: '/scheduled-messages',
    ),
  ];

  final List<NoticeItem> recentNotices = [
    NoticeItem(
      id: 1,
      title: "Water Shutdown Notice",
      date: "Today, 10:30 AM",
      recipients: "All Residents",
      priority: "important",
      status: "published",
    ),
    NoticeItem(
      id: 2,
      title: "Lift Maintenance - Block A",
      date: "Yesterday, 3:00 PM",
      recipients: "Block A",
      priority: "normal",
      status: "published",
    ),
    NoticeItem(
      id: 3,
      title: "Parking Notice",
      date: "Jun 7, 2026",
      recipients: "3 Flats",
      priority: "normal",
      status: "scheduled",
    ),
  ];

  BadgeStyle getPriorityBadge(String priority) {
    switch (priority) {
      case "critical":
        return BadgeStyle(
          backgroundColor: const Color(0xFFFEE2E2),
          textColor: const Color(0xFF991B1B),
        );
      case "important":
        return BadgeStyle(
          backgroundColor: const Color(0xFFFEF3C7),
          textColor: const Color(0xFF92400E),
        );
      default:
        return BadgeStyle(
          backgroundColor: const Color(0xFFEEF2FF),
          textColor: const Color(0xFF5B21B6),
        );
    }
  }

  BadgeStyle getStatusBadge(String status) {
    switch (status) {
      case "published":
        return BadgeStyle(
          backgroundColor: const Color(0xFFD1FAE5),
          textColor: const Color(0xFF065F46),
        );
      case "scheduled":
        return BadgeStyle(
          backgroundColor: const Color(0xFFFEF3C7),
          textColor: const Color(0xFF92400E),
        );
      case "draft":
        return BadgeStyle(
          backgroundColor: const Color(0xFFF3F4F6),
          textColor: const Color(0xFF6B7280),
        );
      default:
        return BadgeStyle(
          backgroundColor: const Color(0xFFF3F4F6),
          textColor: const Color(0xFF6B7280),
        );
    }
  }

  String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              Transform.translate(
                offset: const Offset(0, -12),
                child: Column(
                  children: [
                    _buildStatistics(),
                    _buildQuickActions(),
                    _buildRecentNotices(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.arrow_back,
                    color: Colors.white70,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Back",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Communication Center",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Manage notices and announcements",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GridView.builder(
        itemCount: stats.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.25,
        ),
        itemBuilder: (context, index) {
          final stat = stats[index];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE5E7EB),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: stat.bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    stat.icon,
                    color: stat.color,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  stat.value,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat.label,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quick Actions",
            style: TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            itemCount: quickActions.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemBuilder: (context, index) {
              final action = quickActions[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.pushNamed(context, action.route);
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0D000000),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: action.color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          action.icon,
                          color: action.color,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        action.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF1F2937),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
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
    );
  }

  Widget _buildRecentNotices() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  "Recent Notices",
                  style: TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/sent-notices');
                },
                child: const Text(
                  "View All",
                  style: TextStyle(
                    color: Color(0xFF6C5CE7),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          ...recentNotices.map(
                (notice) {
              final statusBadge = getStatusBadge(notice.status);
              final priorityBadge = getPriorityBadge(notice.priority);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/notice-details',
                      arguments: notice,
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D000000),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                notice.title,
                                style: const TextStyle(
                                  color: Color(0xFF1F2937),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: statusBadge.backgroundColor,
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                              child: Text(
                                capitalize(notice.status),
                                style: TextStyle(
                                  color: statusBadge.textColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          notice.date,
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color:
                                priorityBadge.backgroundColor,
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                              child: Text(
                                capitalize(notice.priority),
                                style: TextStyle(
                                  color: priorityBadge.textColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const Padding(
                              padding:
                              EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                "•",
                                style: TextStyle(
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                            Text(
                              notice.recipients,
                              style: const TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color bgColor;

  StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}

class QuickActionItem {
  final String label;
  final IconData icon;
  final Color color;
  final String route;

  QuickActionItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.route,
  });
}

class NoticeItem {
  final int id;
  final String title;
  final String date;
  final String recipients;
  final String priority;
  final String status;

  NoticeItem({
    required this.id,
    required this.title,
    required this.date,
    required this.recipients,
    required this.priority,
    required this.status,
  });
}

class BadgeStyle {
  final Color backgroundColor;
  final Color textColor;

  BadgeStyle({
    required this.backgroundColor,
    required this.textColor,
  });
}