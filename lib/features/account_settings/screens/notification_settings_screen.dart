import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  Map<String, bool> settings = {
    'pushNotifications': true,
    'emailNotifications': true,
    'smsNotifications': false,
    'emergencyAlerts': true,
    'maintenanceUpdates': true,
    'eventInvitations': true,
    'visitorAlerts': true,
    'deliveryNotifications': true,
    'serviceRequests': true,
    'paymentReminders': true,
    'communityAnnouncements': true,
  };

  void toggleSetting(String key) {
    if (key == 'emergencyAlerts') {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Emergency alerts cannot be disabled',
          ),
        ),
      );
      return;
    }

    setState(() {
      settings[key] = !(settings[key] ?? false);
    });
  }

  Widget buildToggleTile({
    required String keyName,
    required String title,
    required String description,
    required IconData icon,
    Color iconColor =
    const Color(0xFF6C5CE7),
  }) {
    return Container(
      padding:
      const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:
        const Color(0xFFF8F9FD),
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration:
            BoxDecoration(
              color:
              const Color(0xFFEEF2FF),
              borderRadius:
              BorderRadius
                  .circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  title,
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF1F2937),
                    fontSize: 14,
                    fontWeight:
                    FontWeight
                        .w500,
                  ),
                ),
                const SizedBox(
                    height: 2),
                Text(
                  description,
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value:
            settings[keyName] ??
                false,
            activeColor:
            const Color(
                0xFF10B981),
            onChanged: (_) {
              toggleSetting(
                  keyName);
            },
          ),
        ],
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            16),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),
            blurRadius: 8,
            offset:
            const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
            const TextStyle(
              color:
              Color(0xFF1F2937),
              fontSize: 18,
              fontWeight:
              FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  void savePreferences() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Notification preferences saved successfully',
        ),
      ),
    );

    Navigator.pop(context);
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
            bottom: 40,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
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
                    Alignment
                        .topLeft,
                    end: Alignment
                        .bottomRight,
                    colors: [
                      Color(
                          0xFF6C5CE7),
                      Color(
                          0xFF5B4CD4),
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
                        Icons
                            .arrow_back,
                        color: Colors
                            .white70,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    const Text(
                      'Notification Settings',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Manage your notification preferences',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets
                    .all(24),
                child: Column(
                  children: [
                    buildCard(
                      title:
                      'Notification Channels',
                      child: Column(
                        children: [
                          buildToggleTile(
                            keyName:
                            'pushNotifications',
                            title:
                            'Push Notifications',
                            description:
                            'Receive app notifications',
                            icon: Icons
                                .notifications,
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'emailNotifications',
                            title:
                            'Email Notifications',
                            description:
                            'Receive email alerts',
                            icon: Icons
                                .email_outlined,
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'smsNotifications',
                            title:
                            'SMS Notifications',
                            description:
                            'Receive text messages',
                            icon: Icons
                                .message_outlined,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Notification Types',
                      child: Column(
                        children: [
                          buildToggleTile(
                            keyName:
                            'emergencyAlerts',
                            title:
                            'Emergency Alerts',
                            description:
                            'Critical safety notifications',
                            icon: Icons
                                .warning_amber_rounded,
                            iconColor:
                            const Color(
                                0xFFEF4444),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'maintenanceUpdates',
                            title:
                            'Maintenance Updates',
                            description:
                            'Service and repair notifications',
                            icon: Icons
                                .build,
                            iconColor:
                            const Color(
                                0xFFF59E0B),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'eventInvitations',
                            title:
                            'Event Invitations',
                            description:
                            'Community event notifications',
                            icon: Icons
                                .event,
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'visitorAlerts',
                            title:
                            'Visitor Alerts',
                            description:
                            'Guest arrival notifications',
                            icon: Icons
                                .notifications,
                            iconColor:
                            const Color(
                                0xFF3B82F6),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'deliveryNotifications',
                            title:
                            'Delivery Notifications',
                            description:
                            'Package arrival alerts',
                            icon: Icons
                                .inventory_2_outlined,
                            iconColor:
                            const Color(
                                0xFF10B981),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'serviceRequests',
                            title:
                            'Service Requests',
                            description:
                            'Vendor service updates',
                            icon: Icons
                                .build_circle_outlined,
                            iconColor:
                            const Color(
                                0xFFF59E0B),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'paymentReminders',
                            title:
                            'Payment Reminders',
                            description:
                            'Maintenance due notifications',
                            icon: Icons
                                .payments_outlined,
                            iconColor:
                            const Color(
                                0xFFEF4444),
                          ),
                          const SizedBox(
                              height:
                              10),
                          buildToggleTile(
                            keyName:
                            'communityAnnouncements',
                            title:
                            'Community Announcements',
                            description:
                            'General updates',
                            icon: Icons
                                .campaign_outlined,
                          ),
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
                        color:
                        const Color(
                            0xFFFEF3C7),
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child: const Text(
                        'Emergency alerts cannot be disabled for your safety',
                        style: TextStyle(
                          color:
                          Color(
                              0xFFF59E0B),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton(
                        onPressed:
                        savePreferences,
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF6C5CE7),
                          foregroundColor:
                          Colors.white,
                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                        child: const Text(
                          'Save Preferences',
                        ),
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