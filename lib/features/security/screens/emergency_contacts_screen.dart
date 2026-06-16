import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContactModel {
  final String name;
  final String phone;
  final IconData icon;
  final Color color;

  const EmergencyContactModel({
    required this.name,
    required this.phone,
    required this.icon,
    required this.color,
  });
}

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState
    extends State<EmergencyContactsScreen> {
  final List<EmergencyContactModel> contacts = [
    const EmergencyContactModel(
      name: 'Apartment Manager',
      phone: '+91 98765 43210',
      icon: Icons.apartment,
      color: Color(0xFF6C5CE7),
    ),
    const EmergencyContactModel(
      name: 'Maintenance Team',
      phone: '+91 98765 43211',
      icon: Icons.build,
      color: Color(0xFF10B981),
    ),
    const EmergencyContactModel(
      name: 'Police',
      phone: '100',
      icon: Icons.local_police,
      color: Color(0xFF3B82F6),
    ),
    const EmergencyContactModel(
      name: 'Fire Department',
      phone: '101',
      icon: Icons.local_fire_department,
      color: Color(0xFFEF4444),
    ),
    const EmergencyContactModel(
      name: 'Ambulance',
      phone: '102',
      icon: Icons.emergency,
      color: Color(0xFFF59E0B),
    ),
    const EmergencyContactModel(
      name: 'Hospital',
      phone: '+91 98765 43212',
      icon: Icons.local_hospital,
      color: Color(0xFF8B5CF6),
    ),
  ];

  Future<void> _makePhoneCall(String phone) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phone.replaceAll(' ', ''),
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to make phone call',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                24,
                16,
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
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    borderRadius:
                    BorderRadius.circular(8),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize:
                        MainAxisSize.min,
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
                              color:
                              Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Emergency Contacts',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Important phone numbers',
                    style: TextStyle(
                      color: Colors.white.withOpacity(
                        0.8,
                      ),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  24,
                ),
                itemCount: contacts.length,
                itemBuilder:
                    (context, index) {
                  final contact =
                  contacts[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(
                      bottom: 12,
                    ),
                    padding:
                    const EdgeInsets.all(
                      16,
                    ),
                    decoration:
                    BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius
                          .circular(12),
                      border: Border.all(
                        color:
                        const Color(
                          0xFFE5E7EB,
                        ),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color:
                          Color(0x0A000000),
                          blurRadius: 6,
                          offset:
                          Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration:
                                BoxDecoration(
                                  color: contact
                                      .color
                                      .withOpacity(
                                    0.15,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                    12,
                                  ),
                                ),
                                child: Icon(
                                  contact.icon,
                                  color:
                                  contact
                                      .color,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(
                                width: 12,
                              ),
                              Expanded(
                                child:
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      contact
                                          .name,
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF1F2937,
                                        ),
                                        fontSize:
                                        16,
                                        fontWeight:
                                        FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(
                                      height:
                                      4,
                                    ),
                                    Text(
                                      contact
                                          .phone,
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF6B7280,
                                        ),
                                        fontSize:
                                        14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        InkWell(
                          onTap: () {
                            _makePhoneCall(
                              contact.phone,
                            );
                          },
                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration:
                            const BoxDecoration(
                              color: Color(
                                0xFF10B981,
                              ),
                              shape:
                              BoxShape.circle,
                            ),
                            child:
                            const Icon(
                              Icons.phone,
                              color:
                              Colors.white,
                              size: 20,
                            ),
                          ),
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
}