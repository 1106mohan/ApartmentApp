import 'package:flutter/material.dart';

class CompletedJobsScreen extends StatefulWidget {
  const CompletedJobsScreen({super.key});

  @override
  State<CompletedJobsScreen> createState() =>
      _CompletedJobsScreenState();
}

class _CompletedJobsScreenState
    extends State<CompletedJobsScreen> {
  final List<Map<String, dynamic>> jobs = [
    {
      "id": 1,
      "residentName": "Meera Patel",
      "flatNumber": "B-304",
      "serviceType": "Plumbing",
      "completionDate": "June 7, 2024",
      "rating": 5,
      "feedback":
      "Excellent work! Very professional and quick.",
    },
    {
      "id": 2,
      "residentName": "Anil Verma",
      "flatNumber": "A-201",
      "serviceType": "Plumbing",
      "completionDate": "June 6, 2024",
      "rating": 4,
      "feedback":
      "Good service, completed on time.",
    },
    {
      "id": 3,
      "residentName": "Kavita Sharma",
      "flatNumber": "C-405",
      "serviceType": "Plumbing",
      "completionDate": "June 5, 2024",
      "rating": 5,
      "feedback":
      "Very satisfied with the work done.",
    },
  ];

  Widget buildJobCard(
      Map<String, dynamic> job) {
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
                        color: Color(
                            0xFF1F2937),
                        fontSize: 16,
                        fontWeight:
                        FontWeight
                            .w600,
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

              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color:
                    Color(0xFFF59E0B),
                    size: 18,
                  ),
                  const SizedBox(
                      width: 4),
                  Text(
                    job['rating']
                        .toString(),
                    style:
                    const TextStyle(
                      color: Color(
                          0xFF1F2937),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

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

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                size: 16,
                color: Color(0xFF6B7280),
              ),
              const SizedBox(width: 6),
              Text(
                'Completed: ${job['completionDate']}',
                style:
                const TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color:
              const Color(0xFFF8F9FD),
              borderRadius:
              BorderRadius.circular(
                  10),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                const Text(
                  'Feedback',
                  style: TextStyle(
                    color:
                    Color(0xFF6B7280),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  job['feedback'],
                  style:
                  const TextStyle(
                    color:
                    Color(0xFF1F2937),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/job-history-details',
                );
              },
              icon: const Icon(
                Icons.visibility,
                size: 18,
              ),
              label:
              const Text(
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
                      'Completed Jobs',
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
                      'Your job history',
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