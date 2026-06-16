import 'package:flutter/material.dart';

class ServiceModel {
  final String name;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const ServiceModel({
    required this.name,
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}

class ServicesHomeScreen extends StatefulWidget {
  const ServicesHomeScreen({super.key});

  @override
  State<ServicesHomeScreen> createState() =>
      _ServicesHomeScreenState();
}

class _ServicesHomeScreenState
    extends State<ServicesHomeScreen> {
  final List<ServiceModel> services = const [
    ServiceModel(
      name: 'Plumber',
      icon: Icons.plumbing,
      color: Color(0xFF6C5CE7),
      bgColor: Color(0xFFEEF2FF),
    ),
    ServiceModel(
      name: 'Electrician',
      icon: Icons.electrical_services,
      color: Color(0xFFF59E0B),
      bgColor: Color(0xFFFEF3C7),
    ),
    ServiceModel(
      name: 'Cleaner',
      icon: Icons.cleaning_services,
      color: Color(0xFF10B981),
      bgColor: Color(0xFFD1FAE5),
    ),
    ServiceModel(
      name: 'Painter',
      icon: Icons.format_paint,
      color: Color(0xFF8B5CF6),
      bgColor: Color(0xFFEDE9FE),
    ),
    ServiceModel(
      name: 'Car Wash',
      icon: Icons.directions_car,
      color: Color(0xFF06B6D4),
      bgColor: Color(0xFFCFFAFE),
    ),
    ServiceModel(
      name: 'Gardening',
      icon: Icons.eco,
      color: Color(0xFF84CC16),
      bgColor: Color(0xFFECFCCB),
    ),
    ServiceModel(
      name: 'AC Repair',
      icon: Icons.air,
      color: Color(0xFF3B82F6),
      bgColor: Color(0xFFDBEAFE),
    ),
    ServiceModel(
      name: 'Pest Control',
      icon: Icons.bug_report,
      color: Color(0xFFEF4444),
      bgColor: Color(0xFFFEE2E2),
    ),
  ];

  void _openService(ServiceModel service) {
    Navigator.pushNamed(
      context,
      '/book-service',
      arguments: {
        'name': service.name,
        'color': service.color.value,
        'bgColor': service.bgColor.value,
      },
    );
  }

  void _openRequests() {
    Navigator.pushNamed(
      context,
      '/my-service-requests',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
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
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Row(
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
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Services',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Book home services',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      services.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio:
                        0.90,
                      ),
                      itemBuilder:
                          (context, index) {
                        final service =
                        services[index];

                        return InkWell(
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          onTap: () =>
                              _openService(
                                  service),
                          child: Container(
                            padding:
                            const EdgeInsets
                                .all(24),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white,
                              borderRadius:
                              BorderRadius.circular(
                                  16),
                              border:
                              Border.all(
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color:
                                  Color.fromRGBO(
                                    0,
                                    0,
                                    0,
                                    0.05,
                                  ),
                                  blurRadius:
                                  6,
                                  offset:
                                  Offset(
                                      0,
                                      2),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration:
                                  BoxDecoration(
                                    color: service
                                        .bgColor,
                                    borderRadius:
                                    BorderRadius.circular(
                                        16),
                                  ),
                                  child: Icon(
                                    service
                                        .icon,
                                    size: 32,
                                    color: service
                                        .color,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    12),
                                Text(
                                  service
                                      .name,
                                  textAlign:
                                  TextAlign.center,
                                  style:
                                  const TextStyle(
                                    color:
                                    Color(
                                      0xFF1F2937,
                                    ),
                                    fontSize:
                                    15,
                                    fontWeight:
                                    FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(
                        height: 24),

                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child:
                      ElevatedButton(
                        onPressed:
                        _openRequests,
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          const Color(
                            0xFF6C5CE7,
                          ),
                          elevation:
                          8,
                          shadowColor:
                          const Color(
                            0x336C5CE7,
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                        child:
                        const Text(
                          'My Service Requests',
                          style:
                          TextStyle(
                            color:
                            Colors.white,
                            fontSize:
                            16,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}