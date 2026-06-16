import 'package:flutter/material.dart';

class ActiveJobsScreen extends StatefulWidget {
  const ActiveJobsScreen({super.key});

  @override
  State<ActiveJobsScreen> createState() =>
      _ActiveJobsScreenState();
}

class _ActiveJobsScreenState
    extends State<ActiveJobsScreen> {
  final List<Map<String, dynamic>> jobs = [
    {
      "id": 1,
      "residentName": "Rajesh Kumar",
      "flatNumber": "C-102",
      "serviceType": "Plumbing",
      "status": "Accepted",
      "acceptedDate": "2024-06-08",
    },
    {
      "id": 2,
      "residentName": "Sunita Singh",
      "flatNumber": "A-405",
      "serviceType": "Plumbing",
      "status": "In Progress",
      "startedDate": "2024-06-08",
    },
    {
      "id": 3,
      "residentName": "Vikram Mehta",
      "flatNumber": "D-203",
      "serviceType": "Plumbing",
      "status": "Accepted",
      "acceptedDate": "2024-06-07",
    },
  ];

  Widget buildJobCard(
      Map<String, dynamic> job) {
    final bool isInProgress =
        job['status'] == 'In Progress';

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
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Text(
                      job['residentName'],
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

                    const SizedBox(
                        height: 6),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: Color(
                              0xFF6B7280),
                        ),
                        const SizedBox(
                            width: 4),
                        Text(
                          job['flatNumber'],
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6B7280),
                            fontSize:
                            13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration:
                BoxDecoration(
                  color: isInProgress
                      ? const Color(
                      0xFFDBEAFE)
                      : const Color(
                      0xFFD1FAE5),
                  borderRadius:
                  BorderRadius.circular(
                      20),
                ),
                child: Text(
                  job['status'],
                  style: TextStyle(
                    color: isInProgress
                        ? const Color(
                        0xFF3B82F6)
                        : const Color(
                        0xFF10B981),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(
                Icons.build,
                size: 16,
                color: Color(0xFF6B7280),
              ),
              const SizedBox(width: 6),
              Text(
                job['serviceType'],
                style:
                const TextStyle(
                  color:
                  Color(0xFF1F2937),
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          if (job['status'] ==
              'Accepted')
            Row(
              children: [
                Expanded(
                  child:
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/job-details',
                      );
                    },
                    icon: const Icon(
                      Icons.visibility,
                      size: 18,
                    ),
                    label: const Text(
                      'View Details',
                    ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                          0xFFEEF2FF),
                      foregroundColor:
                      const Color(
                          0xFF6C5CE7),
                      elevation: 0,
                    ),
                  ),
                ),

                const SizedBox(
                    width: 8),

                Expanded(
                  child:
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/work-in-progress',
                      );
                    },
                    icon: const Icon(
                      Icons.play_arrow,
                      size: 18,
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
                    ),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child:
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/work-in-progress',
                  );
                },
                icon: const Icon(
                  Icons.visibility,
                  size: 18,
                ),
                label: const Text(
                  'View Progress',
                ),
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                      0xFF6C5CE7),
                  foregroundColor:
                  Colors.white,
                ),
              ),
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
                      'Active Jobs',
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
                      'Manage your ongoing work',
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
                  children: jobs
                      .map(
                        (job) =>
                        Padding(
                          padding:
                          const EdgeInsets.only(
                            bottom: 12,
                          ),
                          child:
                          buildJobCard(
                            job,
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