import 'package:flutter/material.dart';

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key});

  Widget buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color iconBgColor = const Color(0xFFEEF2FF),
    Color iconColor = const Color(0xFF6C5CE7),
    Color valueColor = const Color(0xFF1F2937),
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(12),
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
            CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 14,
                  fontWeight:
                  FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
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
                      'Request Details',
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
                      'Service request information',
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
                    buildCard(
                      title:
                      'Resident Information',
                      child: Column(
                        children: [
                          buildInfoRow(
                            icon:
                            Icons.person,
                            label:
                            'Resident Name',
                            value:
                            'Amit Sharma',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon: Icons
                                .apartment,
                            label:
                            'Apartment',
                            value:
                            'Green Valley Residency',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon: Icons
                                .location_on,
                            label:
                            'Block & Flat Number',
                            value:
                            'B-201',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon:
                            Icons.phone,
                            label:
                            'Mobile Number',
                            value:
                            '+91 98765 43210',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Service Information',
                      child: Column(
                        children: [
                          buildInfoRow(
                            icon:
                            Icons.build,
                            label:
                            'Service Type',
                            value:
                            'Plumbing',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon: Icons
                                .description,
                            label:
                            'Issue Description',
                            value:
                            'Kitchen sink leakage, water dripping continuously',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon: Icons
                                .calendar_month,
                            label:
                            'Preferred Date',
                            value:
                            'June 8, 2024',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon:
                            Icons.access_time,
                            label:
                            'Preferred Time',
                            value:
                            '10:00 AM - 12:00 PM',
                          ),

                          const SizedBox(
                              height:
                              14),

                          buildInfoRow(
                            icon: Icons
                                .warning_amber_rounded,
                            label:
                            'Priority',
                            value: 'High',
                            iconBgColor:
                            const Color(
                                0xFFFEE2E2),
                            iconColor:
                            const Color(
                                0xFFEF4444),
                            valueColor:
                            const Color(
                                0xFFEF4444),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    Row(
                      children: [
                        Expanded(
                          child:
                          OutlinedButton(
                            onPressed:
                                () {
                              Navigator.pop(
                                  context);
                            },
                            style:
                            OutlinedButton.styleFrom(
                              side:
                              const BorderSide(
                                color: Color(
                                    0xFFEF4444),
                                width: 2,
                              ),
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
                            child:
                            const Text(
                              'Reject',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFFEF4444),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child:
                          ElevatedButton(
                            onPressed:
                                () {
                              Navigator.pushNamed(
                                context,
                                '/accept-job-confirmation',
                              );
                            },
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xFF6C5CE7),
                              foregroundColor:
                              Colors.white,
                              elevation:
                              4,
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
                            child:
                            const Text(
                              'Accept Request',
                            ),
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
      ),
    );
  }
}