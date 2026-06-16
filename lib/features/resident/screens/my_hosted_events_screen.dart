import 'package:flutter/material.dart';

class MyHostedEventsScreen extends StatefulWidget {
  const MyHostedEventsScreen({super.key});

  @override
  State<MyHostedEventsScreen> createState() => _MyHostedEventsScreenState();
}

class _MyHostedEventsScreenState extends State<MyHostedEventsScreen> {
  String activeTab = 'upcoming';

  final Map<String, List<Map<String, dynamic>>> events = {
    'upcoming': [
      {
        'id': 1,
        'name': 'Birthday Celebration',
        'date': 'Jun 20, 2024',
        'time': '6:00 PM',
        'invited': 10,
        'accepted': 6,
        'pending': 3,
        'declined': 1,
      },
      {
        'id': 2,
        'name': 'Diwali Party',
        'date': 'Nov 1, 2024',
        'time': '7:00 PM',
        'invited': 15,
        'accepted': 8,
        'pending': 7,
        'declined': 0,
      },
    ],
    'completed': [
      {
        'id': 3,
        'name': 'House Warming',
        'date': 'May 15, 2024',
        'time': '5:00 PM',
        'invited': 12,
        'accepted': 10,
        'declined': 2,
      },
    ],
    'drafts': [
      {
        'id': 4,
        'name': 'Summer BBQ',
        'date': 'Draft',
        'invited': 0,
      },
    ],
  };

  void _continueDraft(Map<String, dynamic> event) {
    Navigator.pushNamed(
      context,
      '/create-private-event',
      arguments: event,
    );
  }

  void _deleteDraft(Map<String, dynamic> event) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${event['name']} deleted',
        ),
      ),
    );
  }

  void _editEvent(Map<String, dynamic> event) {
    Navigator.pushNamed(
      context,
      '/edit-event',
      arguments: event,
    );
  }

  void _cancelEvent(Map<String, dynamic> event) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${event['name']} cancelled',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentEvents = events[activeTab] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6C5CE7),
        elevation: 8,
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/create-private-event',
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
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
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'My Events',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Events you've created",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Tabs
            Transform.translate(
              offset: const Offset(0, -12),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Row(
                  children: [
                    _buildTab('upcoming'),
                    const SizedBox(width: 8),
                    _buildTab('completed'),
                    const SizedBox(width: 8),
                    _buildTab('drafts'),
                  ],
                ),
              ),
            ),

            // Event List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                itemCount: currentEvents.length,
                itemBuilder: (context, index) {
                  final event = currentEvents[index];

                  return Container(
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.05),
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEEF2FF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.calendar_month,
                                color: Color(0xFF6C5CE7),
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    event['name'],
                                    style: const TextStyle(
                                      color: Color(0xFF1F2937),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    event['date'],
                                    style: const TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 13,
                                    ),
                                  ),
                                  if (event['time'] != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        event['time'],
                                        style: const TextStyle(
                                          color: Color(0xFF9CA3AF),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        if (activeTab != 'drafts') ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _statCard(
                                  value: '${event['invited']}',
                                  label: 'Invited',
                                  bgColor: const Color(0xFFF8F9FD),
                                  valueColor: const Color(0xFF1F2937),
                                  labelColor: const Color(0xFF6B7280),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _statCard(
                                  value: '${event['accepted']}',
                                  label: 'Accepted',
                                  bgColor: const Color(0xFFD1FAE5),
                                  valueColor: const Color(0xFF10B981),
                                  labelColor: const Color(0xFF065F46),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: activeTab == 'upcoming'
                                    ? _statCard(
                                  value: '${event['pending']}',
                                  label: 'Pending',
                                  bgColor: const Color(0xFFFEF3C7),
                                  valueColor: const Color(0xFFF59E0B),
                                  labelColor: const Color(0xFF92400E),
                                )
                                    : _statCard(
                                  value: '${event['declined']}',
                                  label: 'Declined',
                                  bgColor: const Color(0xFFFEE2E2),
                                  valueColor: const Color(0xFFEF4444),
                                  labelColor: const Color(0xFF991B1B),
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            if (activeTab == 'drafts') ...[
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () => _continueDraft(event),
                                  icon: const Icon(
                                    Icons.edit,
                                    size: 18,
                                    color: Color(0xFF6C5CE7),
                                  ),
                                  label: const Text('Continue'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFEEF2FF),
                                    foregroundColor: const Color(0xFF6C5CE7),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: () => _deleteDraft(event),
                                style: IconButton.styleFrom(
                                  backgroundColor: const Color(0xFFFEE2E2),
                                ),
                                icon: const Icon(
                                  Icons.cancel,
                                  color: Color(0xFFEF4444),
                                ),
                              ),
                            ] else ...[
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/event-details-hosted',
                                      arguments: event,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.visibility,
                                    size: 18,
                                    color: Color(0xFF6C5CE7),
                                  ),
                                  label: const Text('View Details'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFEEF2FF),
                                    foregroundColor: const Color(0xFF6C5CE7),
                                    elevation: 0,
                                  ),
                                ),
                              ),
                              if (activeTab == 'upcoming') ...[
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () => _editEvent(event),
                                  style: IconButton.styleFrom(
                                    backgroundColor: const Color(0xFFD1FAE5),
                                  ),
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xFF10B981),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () => _cancelEvent(event),
                                  style: IconButton.styleFrom(
                                    backgroundColor: const Color(0xFFFEE2E2),
                                  ),
                                  icon: const Icon(
                                    Icons.cancel,
                                    color: Color(0xFFEF4444),
                                  ),
                                ),
                              ],
                            ],
                          ],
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

  Widget _buildTab(String tab) {
    final bool selected = activeTab == tab;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            activeTab = tab;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF6C5CE7) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: selected
                ? null
                : Border.all(
              color: const Color(0xFFE5E7EB),
            ),
            boxShadow: selected
                ? const [
              BoxShadow(
                color: Color.fromRGBO(108, 92, 231, 0.25),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ]
                : null,
          ),
          child: Text(
            '${tab[0].toUpperCase()}${tab.substring(1)}',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard({
    required String value,
    required String label,
    required Color bgColor,
    required Color valueColor,
    required Color labelColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}