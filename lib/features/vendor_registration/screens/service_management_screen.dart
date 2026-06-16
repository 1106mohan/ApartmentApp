import 'package:flutter/material.dart';

class ServiceManagementScreen extends StatefulWidget {
  const ServiceManagementScreen({super.key});

  @override
  State<ServiceManagementScreen> createState() =>
      _ServiceManagementScreenState();
}

class _ServiceManagementScreenState
    extends State<ServiceManagementScreen> {
  final List<Map<String, dynamic>> services = [
    {
      "name": "Plumbing",
      "icon": Icons.build,
      "active": true,
      "color": const Color(0xFF6C5CE7),
    },
    {
      "name": "Electrical",
      "icon": Icons.electrical_services,
      "active": false,
      "color": const Color(0xFFF59E0B),
    },
    {
      "name": "Cleaning",
      "icon": Icons.cleaning_services,
      "active": false,
      "color": const Color(0xFF10B981),
    },
    {
      "name": "Painting",
      "icon": Icons.format_paint,
      "active": false,
      "color": const Color(0xFFEF4444),
    },
    {
      "name": "Car Wash",
      "icon": Icons.directions_car,
      "active": false,
      "color": const Color(0xFF3B82F6),
    },
    {
      "name": "Gardening",
      "icon": Icons.park,
      "active": false,
      "color": const Color(0xFF10B981),
    },
  ];

  void toggleService(int index) {
    setState(() {
      services[index]['active'] =
      !(services[index]['active'] as bool);
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  Widget buildServiceCard(
      Map<String, dynamic> service,
      int index) {
    final bool active =
    service['active'] as bool;

    final Color color =
    service['color'] as Color;

    return Container(
      padding: const EdgeInsets.all(16),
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
            Colors.black.withOpacity(
              0.05,
            ),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color:
              color.withOpacity(0.15),
              borderRadius:
              BorderRadius.circular(
                  12),
            ),
            child: Icon(
              service['icon'],
              color: color,
              size: 24,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  service['name'],
                  style: const TextStyle(
                    color:
                    Color(0xFF1F2937),
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(
                        0xFFD1FAE5)
                        : const Color(
                        0xFFF3F4F6),
                    borderRadius:
                    BorderRadius.circular(
                        20),
                  ),
                  child: Text(
                    active
                        ? 'Active'
                        : 'Inactive',
                    style: TextStyle(
                      color: active
                          ? const Color(
                          0xFF10B981)
                          : const Color(
                          0xFF6B7280),
                      fontSize: 11,
                      fontWeight:
                      FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              InkWell(
                onTap: () {
                  showMessage(
                    'Edit ${service['name']}',
                  );
                },
                borderRadius:
                BorderRadius.circular(
                    10),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                        0xFFEEF2FF),
                    borderRadius:
                    BorderRadius.circular(
                        10),
                  ),
                  child: const Icon(
                    Icons.edit,
                    color:
                    Color(0xFF6C5CE7),
                    size: 20,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              IconButton(
                onPressed: () {
                  toggleService(index);
                },
                icon: Icon(
                  active
                      ? Icons.toggle_on
                      : Icons.toggle_off,
                  size: 42,
                  color: active
                      ? const Color(
                      0xFF10B981)
                      : const Color(
                      0xFF9CA3AF),
                ),
              ),
            ],
          ),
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
            bottom: 30,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  20,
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
                        Colors.white,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'My Services',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Manage service offerings',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(
                    24),
                child: Column(
                  children: [
                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton.icon(
                        onPressed: () {
                          showMessage(
                            'Add New Service',
                          );
                        },
                        icon:
                        const Icon(
                          Icons.add,
                        ),
                        label:
                        const Text(
                          'Add New Service',
                        ),
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF6C5CE7),
                          foregroundColor:
                          Colors.white,
                          elevation: 4,
                          padding:
                          const EdgeInsets.symmetric(
                            vertical:
                            16,
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    ...services
                        .asMap()
                        .entries
                        .map(
                          (entry) =>
                          Padding(
                            padding:
                            const EdgeInsets.only(
                              bottom: 12,
                            ),
                            child:
                            buildServiceCard(
                              entry.value,
                              entry.key,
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