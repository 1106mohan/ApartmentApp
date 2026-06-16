import 'package:flutter/material.dart';

class NoticeDetailsScreen extends StatefulWidget {
  const NoticeDetailsScreen({super.key});

  @override
  State<NoticeDetailsScreen> createState() => _NoticeDetailsScreenState();
}

class _NoticeDetailsScreenState extends State<NoticeDetailsScreen> {
  final Map<String, dynamic> notice = {
    'title': 'Water Shutdown Notice',
    'category': 'General',
    'priority': 'normal',
    'createdDate': 'Today',
    'recipients': 245,
  };

  Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'critical':
        return const Color(0xFFEF4444);
      case 'important':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF6C5CE7);
    }
  }

  Color getPriorityBg(String priority) {
    switch (priority.toLowerCase()) {
      case 'critical':
        return const Color(0xFFFEE2E2);
      case 'important':
        return const Color(0xFFFEF3C7);
      default:
        return const Color(0xFFEEF2FF);
    }
  }

  void handleViewReport() {
    Navigator.pushNamed(context, '/delivery-reports');
  }

  void handleResend() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notice resent to pending recipients'),
      ),
    );
  }

  Future<void> handleArchive() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Archive Notice'),
          content: const Text(
            'Are you sure you want to archive this notice?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Archive'),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notice archived'),
        ),
      );

      Navigator.pop(context);
    }
  }

  Widget buildMetaTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF6C5CE7),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildChannelCard({
    required IconData icon,
    required String title,
    required bool active,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFFEEF2FF)
            : const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(12),
        border: active
            ? null
            : Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: active
                ? const Color(0xFF6C5CE7)
                : const Color(0xFF9CA3AF),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              color: active
                  ? const Color(0xFF1F2937)
                  : const Color(0xFF9CA3AF),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildStatCard({
    required String value,
    required String label,
    required Color bg,
    required Color valueColor,
    required Color labelColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    Color? backgroundColor,
    Color? textColor,
    Color? borderColor,
    bool outlined = false,
  }) {
    if (outlined) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Text(title),
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: BorderSide(
              color: borderColor!,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: backgroundColor?.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final priority = notice['priority'] ?? 'normal';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 80),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  12,
                  24,
                  96,
                ),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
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
                    TextButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Notice Details',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      notice['category'] ?? 'General',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -64),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFE5E7EB),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: getPriorityBg(priority),
                                    borderRadius:
                                    BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${priority[0].toUpperCase()}${priority.substring(1)} Priority',
                                    style: TextStyle(
                                      color:
                                      getPriorityColor(priority),
                                      fontSize: 12,
                                      fontWeight:
                                      FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Text(
                                  notice['createdDate'] ??
                                      'Today',
                                  style: const TextStyle(
                                    color: Color(0xFF9CA3AF),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            Text(
                              notice['title'] ??
                                  'Water Shutdown Notice',
                              style: const TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 16),

                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FD),
                                borderRadius:
                                BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Please be informed that water supply will be temporarily suspended on June 10, 2026 from 10:00 AM to 4:00 PM for maintenance work. Please store adequate water for the day. Inconvenience is regretted.',
                                style: TextStyle(
                                  color: Color(0xFF6B7280),
                                  fontSize: 14,
                                  height: 1.6,
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            buildMetaTile(
                              icon: Icons.person_outline,
                              label: 'Created By',
                              value: 'Apartment Manager',
                            ),

                            const SizedBox(height: 16),

                            buildMetaTile(
                              icon: Icons.calendar_month,
                              label: 'Created Date',
                              value: notice['createdDate'] ??
                                  'Today, 10:30 AM',
                            ),

                            const SizedBox(height: 16),

                            buildMetaTile(
                              icon: Icons.groups_outlined,
                              label: 'Target Audience',
                              value:
                              '${notice['recipients'] ?? 245} Recipients • All Residents',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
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
                              Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Delivery Channels',
                              style: TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),
                            GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics:
                              const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 2.6,
                              children: [
                                buildChannelCard(
                                  icon:
                                  Icons.notifications_outlined,
                                  title: 'Push',
                                  active: true,
                                ),
                                buildChannelCard(
                                  icon: Icons.smartphone,
                                  title: 'In-App',
                                  active: true,
                                ),
                                buildChannelCard(
                                  icon: Icons.sms_outlined,
                                  title: 'SMS',
                                  active: false,
                                ),
                                buildChannelCard(
                                  icon: Icons.email_outlined,
                                  title: 'Email',
                                  active: false,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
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
                              Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Delivery Status',
                              style: TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 16),
                            GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics:
                              const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 1.5,
                              children: [
                                buildStatCard(
                                  value: '245',
                                  label: 'Delivered',
                                  bg: const Color(0xFFD1FAE5),
                                  valueColor:
                                  const Color(0xFF10B981),
                                  labelColor:
                                  const Color(0xFF065F46),
                                ),
                                buildStatCard(
                                  value: '189',
                                  label: 'Read',
                                  bg: const Color(0xFFEEF2FF),
                                  valueColor:
                                  const Color(0xFF6C5CE7),
                                  labelColor:
                                  const Color(0xFF5B21B6),
                                ),
                                buildStatCard(
                                  value: '56',
                                  label: 'Unread',
                                  bg: const Color(0xFFFEF3C7),
                                  valueColor:
                                  const Color(0xFFF59E0B),
                                  labelColor:
                                  const Color(0xFF92400E),
                                ),
                                buildStatCard(
                                  value: '0',
                                  label: 'Failed',
                                  bg: const Color(0xFFFEE2E2),
                                  valueColor:
                                  const Color(0xFFEF4444),
                                  labelColor:
                                  const Color(0xFF991B1B),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      buildActionButton(
                        title: 'View Delivery Report',
                        icon: Icons.bar_chart,
                        backgroundColor:
                        const Color(0xFF6C5CE7),
                        onTap: handleViewReport,
                      ),

                      const SizedBox(height: 12),

                      buildActionButton(
                        title: 'Resend',
                        icon: Icons.send,
                        outlined: true,
                        borderColor:
                        const Color(0xFF10B981),
                        textColor:
                        const Color(0xFF10B981),
                        onTap: handleResend,
                      ),

                      const SizedBox(height: 12),

                      buildActionButton(
                        title: 'Archive',
                        icon: Icons.archive_outlined,
                        outlined: true,
                        borderColor:
                        const Color(0xFF6B7280),
                        textColor:
                        const Color(0xFF6B7280),
                        onTap: handleArchive,
                      ),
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