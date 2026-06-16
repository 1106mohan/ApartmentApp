import 'package:flutter/material.dart';

class ActiveSessionsScreen extends StatefulWidget {
  const ActiveSessionsScreen({super.key});

  @override
  State<ActiveSessionsScreen> createState() =>
      _ActiveSessionsScreenState();
}

class _ActiveSessionsScreenState
    extends State<ActiveSessionsScreen> {
  final List<Map<String, dynamic>> sessions = [
    {
      "id": 1,
      "deviceName": "Current Device",
      "deviceType": "Android Phone",
      "browser": "Chrome",
      "location": "Mumbai, Maharashtra",
      "lastActive": "Active now",
      "isCurrent": true,
      "icon": Icons.smartphone,
    },
    {
      "id": 2,
      "deviceName": "Android Device",
      "deviceType": "Samsung Galaxy",
      "browser": "Chrome",
      "location": "Mumbai, Maharashtra",
      "lastActive": "2 hours ago",
      "isCurrent": false,
      "icon": Icons.smartphone,
    },
    {
      "id": 3,
      "deviceName": "Chrome Browser",
      "deviceType": "Windows PC",
      "browser": "Chrome",
      "location": "Pune, Maharashtra",
      "lastActive": "1 day ago",
      "isCurrent": false,
      "icon": Icons.monitor,
    },
    {
      "id": 4,
      "deviceName": "Tablet Device",
      "deviceType": "iPad",
      "browser": "Safari",
      "location": "Delhi, India",
      "lastActive": "3 days ago",
      "isCurrent": false,
      "icon": Icons.tablet,
    },
  ];

  void handleLogout(int sessionId) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Session $sessionId logged out',
        ),
      ),
    );
  }

  Widget buildSessionCard(
      Map<String, dynamic> session,
      ) {
    final bool isCurrent =
    session['isCurrent'] as bool;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: isCurrent
              ? const Color(0xFF6C5CE7)
              : const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isCurrent
                      ? const Color(
                      0xFFEEF2FF)
                      : const Color(
                      0xFFF8F9FD),
                  borderRadius:
                  BorderRadius.circular(
                      12),
                ),
                child: Icon(
                  session['icon'],
                  color: isCurrent
                      ? const Color(
                      0xFF6C5CE7)
                      : const Color(
                      0xFF6B7280),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            session[
                            'deviceName'],
                            style:
                            const TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight
                                  .w600,
                              color: Color(
                                  0xFF1F2937),
                            ),
                          ),
                        ),

                        if (isCurrent)
                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFD1FAE5),
                              borderRadius:
                              BorderRadius.circular(
                                  20),
                            ),
                            child:
                            const Text(
                              'Current',
                              style:
                              TextStyle(
                                color:
                                Color(
                                    0xFF10B981),
                                fontSize:
                                11,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      '${session['deviceType']} • ${session['browser']}',
                      style:
                      const TextStyle(
                        color: Color(
                            0xFF6B7280),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Color(0xFF6B7280),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  session['location'],
                  style:
                  const TextStyle(
                    color:
                    Color(0xFF6B7280),
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(
                Icons.access_time,
                size: 16,
                color: Color(0xFF6B7280),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  session['lastActive'],
                  style:
                  const TextStyle(
                    color:
                    Color(0xFF6B7280),
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          if (!isCurrent) ...[
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  handleLogout(
                    session['id'],
                  );
                },
                icon: const Icon(
                  Icons.logout,
                  size: 18,
                ),
                label:
                const Text(
                  'Logout Device',
                ),
                style:
                ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor:
                  const Color(
                      0xFFFEE2E2),
                  foregroundColor:
                  const Color(
                      0xFFEF4444),
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                        12),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 40,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  12,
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
                        Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Active Sessions',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage your logged-in devices',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  children: sessions
                      .map(
                        (session) =>
                        Padding(
                          padding:
                          const EdgeInsets.only(
                              bottom:
                              12),
                          child:
                          buildSessionCard(
                            session,
                          ),
                        ),
                  )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}