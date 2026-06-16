import 'package:flutter/material.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

  Widget buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius:
            BorderRadius.circular(12),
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
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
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

  @override
  Widget build(BuildContext context) {
    final timeline = [
      {
        'status':
        'Request Received',
        'date':
        'June 8, 2024 - 09:30 AM',
        'completed': true,
      },
      {
        'status':
        'Job Accepted',
        'date':
        'June 8, 2024 - 10:15 AM',
        'completed': true,
      },
      {
        'status':
        'In Progress',
        'date': 'Pending',
        'completed': false,
      },
      {
        'status': 'Completed',
        'date': 'Pending',
        'completed': false,
      },
    ];

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child:
        SingleChildScrollView(
          padding:
          const EdgeInsets.only(
            bottom: 30,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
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
                        Icons.arrow_back,
                        color:
                        Colors.white,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Job Details',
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
                      'Complete job information',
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
                      'Resident Details',
                      child: Column(
                        children: [
                          buildInfoTile(
                            icon: Icons.person,
                            label: 'Name',
                            value:
                            'Rajesh Kumar',
                          ),
                          const SizedBox(
                              height:
                              12),
                          buildInfoTile(
                            icon: Icons
                                .location_on,
                            label:
                            'Flat Number',
                            value:
                            'C-102',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Service Details',
                      child: Column(
                        children: [
                          buildInfoTile(
                            icon:
                            Icons.build,
                            label:
                            'Service Type',
                            value:
                            'Plumbing',
                          ),
                          const SizedBox(
                              height:
                              12),
                          buildInfoTile(
                            icon: Icons
                                .description,
                            label:
                            'Issue Description',
                            value:
                            'Toilet flush issue, needs repair',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Issue Photos',
                      child: Row(
                        children:
                        List.generate(
                          2,
                              (index) =>
                              Expanded(
                                child:
                                Container(
                                  margin:
                                  EdgeInsets.only(
                                    right: index ==
                                        0
                                        ? 8
                                        : 0,
                                  ),
                                  height:
                                  100,
                                  decoration:
                                  BoxDecoration(
                                    color: const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child:
                                  const Icon(
                                    Icons
                                        .image,
                                    size:
                                    32,
                                    color: Color(
                                        0xFF9CA3AF),
                                  ),
                                ),
                              ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Job Timeline',
                      child: Column(
                        children:
                        timeline.map(
                              (item) {
                            final completed =
                            item['completed']
                            as bool;

                            return Padding(
                              padding:
                              const EdgeInsets.only(
                                bottom:
                                12,
                              ),
                              child:
                              Row(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                    32,
                                    height:
                                    32,
                                    decoration:
                                    BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: completed
                                          ? const Color(
                                          0xFF10B981)
                                          : const Color(
                                          0xFFE5E7EB),
                                    ),
                                    child: completed
                                        ? const Icon(
                                      Icons.check,
                                      size: 18,
                                      color: Colors.white,
                                    )
                                        : null,
                                  ),

                                  const SizedBox(
                                      width:
                                      12),

                                  Expanded(
                                    child:
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item['status']
                                              .toString(),
                                          style:
                                          TextStyle(
                                            color: completed
                                                ? const Color(
                                                0xFF1F2937)
                                                : const Color(
                                                0xFF6B7280),
                                          ),
                                        ),
                                        Text(
                                          item['date']
                                              .toString(),
                                          style:
                                          const TextStyle(
                                            color: Color(
                                                0xFF9CA3AF),
                                            fontSize:
                                            12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ).toList(),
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
                            0xFFEEF2FF),
                        borderRadius:
                        BorderRadius.circular(
                            16),
                        border:
                        Border.all(
                          color: const Color(
                              0xFF6C5CE7),
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons
                                    .access_time,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                              SizedBox(
                                  width:
                                  8),
                              Text(
                                'Current Status',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                      0xFF6C5CE7),
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                              height:
                              8),
                          Text(
                            'Job Accepted - Ready to Start',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    Row(
                      children: [
                        Expanded(
                          child:
                          ElevatedButton.icon(
                            onPressed:
                                () {
                              Navigator.pushNamed(
                                context,
                                '/work-in-progress',
                              );
                            },
                            icon:
                            const Icon(
                              Icons
                                  .play_arrow,
                            ),
                            label:
                            const Text(
                              'Start Work',
                            ),
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xFF6C5CE7),
                              foregroundColor:
                              Colors.white,
                              padding:
                              const EdgeInsets.symmetric(
                                vertical:
                                16,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child:
                          ElevatedButton.icon(
                            onPressed:
                                () {
                              Navigator.pushNamed(
                                context,
                                '/complete-job',
                              );
                            },
                            icon:
                            const Icon(
                              Icons
                                  .check_circle,
                            ),
                            label:
                            const Text(
                              'Complete',
                            ),
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xFF10B981),
                              foregroundColor:
                              Colors.white,
                              padding:
                              const EdgeInsets.symmetric(
                                vertical:
                                16,
                              ),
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