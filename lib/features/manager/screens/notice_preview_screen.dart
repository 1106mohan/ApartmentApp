import 'package:flutter/material.dart';

class NoticePreviewScreen extends StatefulWidget {
  const NoticePreviewScreen({super.key});

  @override
  State<NoticePreviewScreen> createState() => _NoticePreviewScreenState();
}

class _NoticePreviewScreenState extends State<NoticePreviewScreen> {
  final Map<String, dynamic> noticeData = {
    "title": "Water Shutdown Notice",
    "description":
    "Water supply will be temporarily suspended on June 10, 2026 from 10:00 AM to 4:00 PM for maintenance work.",
    "priority": "normal",
    "category": "general",
    "recipientCount": 245,
    "targetAudience": "blocks",
    "selectedBlocks": ["A", "B", "C"],
    "sendTiming": "schedule",
    "scheduledDate": "10 Jun 2026",
    "scheduledTime": "10:00 AM",
    "deliveryChannels": {
      "push": true,
      "inApp": true,
      "sms": true,
      "email": false,
    }
  };

  void handlePublish() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notice published successfully!'),
      ),
    );

    Navigator.pushNamed(context, '/sent-notices');
  }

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

  String getAudienceText() {
    final audience = noticeData['targetAudience'];

    if (audience == 'all') {
      return 'All Residents';
    }

    if (audience == 'blocks') {
      return '${(noticeData['selectedBlocks'] as List?)?.length ?? 0} Block(s)';
    }

    if (audience == 'flats') {
      return '${(noticeData['selectedFlats'] as List?)?.length ?? 0} Flat(s)';
    }

    return '${(noticeData['selectedResidents'] as List?)?.length ?? 0} Resident(s)';
  }

  Widget buildMetaTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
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
            size: 20,
            color: const Color(0xFF6C5CE7),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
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
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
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
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF6C5CE7),
            size: 20,
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionButton({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
    required Color backgroundColor,
    Color? textColor,
    bool outlined = false,
  }) {
    if (outlined) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon),
          label: Text(title),
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: const BorderSide(
              color: Color(0xFF6C5CE7),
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
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deliveryChannels =
    noticeData['deliveryChannels'] as Map<String, dynamic>;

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
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
                      'Preview Notice',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Review before publishing',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -64),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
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
                                  padding:
                                  const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: getPriorityBg(
                                      noticeData['priority'],
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    noticeData['priority']
                                        .toString()[0]
                                        .toUpperCase() +
                                        noticeData['priority']
                                            .toString()
                                            .substring(1),
                                    style: TextStyle(
                                      color: getPriorityColor(
                                        noticeData['priority'],
                                      ),
                                      fontSize: 12,
                                      fontWeight:
                                      FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  noticeData['category']
                                      .toString()[0]
                                      .toUpperCase() +
                                      noticeData['category']
                                          .toString()
                                          .substring(1),
                                  style: const TextStyle(
                                    color: Color(0xFF9CA3AF),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              noticeData['title'],
                              style: const TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FD),
                                borderRadius:
                                BorderRadius.circular(12),
                              ),
                              child: Text(
                                noticeData['description'],
                                style: const TextStyle(
                                  color: Color(0xFF6B7280),
                                  fontSize: 14,
                                  height: 1.6,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            buildMetaTile(
                              icon: Icons.groups,
                              title: 'Recipients',
                              value:
                              '${noticeData['recipientCount']} • ${getAudienceText()}',
                            ),
                            if (noticeData['sendTiming'] ==
                                'schedule') ...[
                              const SizedBox(height: 16),
                              buildMetaTile(
                                icon: Icons.calendar_month,
                                title: 'Scheduled For',
                                value:
                                '${noticeData['scheduledDate']} at ${noticeData['scheduledTime']}',
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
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
                                if (deliveryChannels['push'])
                                  buildChannelCard(
                                    icon: Icons.notifications,
                                    title: 'Push',
                                  ),
                                if (deliveryChannels['inApp'])
                                  buildChannelCard(
                                    icon: Icons.smartphone,
                                    title: 'In-App',
                                  ),
                                if (deliveryChannels['sms'])
                                  buildChannelCard(
                                    icon: Icons.sms,
                                    title: 'SMS',
                                  ),
                                if (deliveryChannels['email'])
                                  buildChannelCard(
                                    icon: Icons.email,
                                    title: 'Email',
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    if (noticeData['targetAudience'] ==
                        'blocks' &&
                        (noticeData['selectedBlocks'] as List)
                            .isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 24),
                        child: Container(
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
                                'Selected Blocks',
                                style: TextStyle(
                                  color: Color(0xFF1F2937),
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: (noticeData[
                                'selectedBlocks'] as List)
                                    .map(
                                      (block) => Container(
                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                          0xFFEEF2FF),
                                      borderRadius:
                                      BorderRadius.circular(
                                          8),
                                    ),
                                    child: Text(
                                      'Block $block',
                                      style:
                                      const TextStyle(
                                        color: Color(
                                            0xFF6C5CE7),
                                      ),
                                    ),
                                  ),
                                )
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                      ),
                      child: Column(
                        children: [
                          buildActionButton(
                            title: 'Publish Notice',
                            icon: Icons.send,
                            backgroundColor:
                            const Color(0xFF10B981),
                            onPressed: handlePublish,
                          ),
                          const SizedBox(height: 12),
                          buildActionButton(
                            title: 'Edit',
                            icon: Icons.edit,
                            backgroundColor: Colors.white,
                            outlined: true,
                            textColor:
                            const Color(0xFF6C5CE7),
                            onPressed: () {
                              Navigator.pop(context);
                            },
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