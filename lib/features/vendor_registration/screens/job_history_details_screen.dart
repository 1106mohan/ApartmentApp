import 'package:flutter/material.dart';

class JobHistoryDetailsScreen extends StatelessWidget {
  const JobHistoryDetailsScreen({super.key});

  Widget buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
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

  Widget buildStarRating() {
    return Row(
      children: List.generate(
        5,
            (index) => const Padding(
          padding:
          EdgeInsets.only(
            right: 2,
          ),
          child: Icon(
            Icons.star,
            color:
            Color(0xFFF59E0B),
            size: 20,
          ),
        ),
      ),
    );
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
                      'Completed Job Details',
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
                      'Job completion summary',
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
                      'Resident Information',
                      child: Column(
                        children: [
                          buildInfoTile(
                            icon: Icons.person,
                            label: 'Name',
                            value:
                            'Meera Patel',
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
                            'B-304',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Issue Details',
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
                            'Kitchen sink pipe replacement and faucet repair',
                          ),
                          const SizedBox(
                              height:
                              12),
                          buildInfoTile(
                            icon: Icons
                                .calendar_month,
                            label:
                            'Completion Date',
                            value:
                            'June 7, 2024',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Completion Notes',
                      child:
                      const Text(
                        'Replaced the old sink pipe with new PVC pipe. Fixed the dripping faucet by replacing washer. Tested for leaks and ensured proper water flow.',
                        style:
                        TextStyle(
                          color:
                          Color(
                              0xFF6B7280),
                          fontSize:
                          14,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Before/After Photos',
                      child: Row(
                        children: [
                          Expanded(
                            child:
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Before',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF6B7280),
                                    fontSize:
                                    12,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    8),
                                Container(
                                  height:
                                  120,
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child:
                                  const Center(
                                    child:
                                    Icon(
                                      Icons
                                          .image,
                                      size:
                                      32,
                                      color:
                                      Color(
                                          0xFF9CA3AF),
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                                const Text(
                                  'After',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF6B7280),
                                    fontSize:
                                    12,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    8),
                                Container(
                                  height:
                                  120,
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child:
                                  const Center(
                                    child:
                                    Icon(
                                      Icons
                                          .image,
                                      size:
                                      32,
                                      color:
                                      Color(
                                          0xFF9CA3AF),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      title:
                      'Rating',
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              const Text(
                                'Resident Rating',
                                style:
                                TextStyle(
                                  color: Color(
                                      0xFF1F2937),
                                ),
                              ),
                              buildStarRating(),
                            ],
                          ),

                          const SizedBox(
                              height:
                              16),

                          Container(
                            width:
                            double.infinity,
                            padding:
                            const EdgeInsets.all(
                                12),
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFF8F9FD),
                              borderRadius:
                              BorderRadius.circular(
                                  10),
                            ),
                            child:
                            const Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Feedback',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF6B7280),
                                    fontSize:
                                    12,
                                  ),
                                ),
                                SizedBox(
                                    height:
                                    4),
                                Text(
                                  'Excellent work! Very professional and quick.',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF1F2937),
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