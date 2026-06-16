import 'package:flutter/material.dart';

class RatingsReviewsScreen extends StatelessWidget {
  const RatingsReviewsScreen({super.key});

  Widget buildCard({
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
      child: child,
    );
  }

  Widget buildStars(int rating,
      {double size = 16}) {
    return Row(
      mainAxisSize:
      MainAxisSize.min,
      children: List.generate(
        5,
            (index) => Icon(
          Icons.star,
          size: size,
          color: index < rating
              ? const Color(
              0xFFF59E0B)
              : const Color(
              0xFFE5E7EB),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ratingBreakdown = [
      {
        'stars': 5,
        'count': 85,
        'percentage': 68.0,
      },
      {
        'stars': 4,
        'count': 28,
        'percentage': 22.0,
      },
      {
        'stars': 3,
        'count': 10,
        'percentage': 8.0,
      },
      {
        'stars': 2,
        'count': 2,
        'percentage': 2.0,
      },
      {
        'stars': 1,
        'count': 0,
        'percentage': 0.0,
      },
    ];

    final reviews = [
      {
        'residentName':
        'Meera Patel',
        'rating': 5,
        'comment':
        'Excellent work! Very professional and quick. Fixed the plumbing issue efficiently.',
        'date':
        'June 7, 2024',
      },
      {
        'residentName':
        'Rajesh Kumar',
        'rating': 5,
        'comment':
        'Great service, completed on time. Very satisfied with the work done.',
        'date':
        'June 5, 2024',
      },
      {
        'residentName':
        'Anil Verma',
        'rating': 4,
        'comment':
        'Good service, completed on time. Would recommend.',
        'date':
        'June 3, 2024',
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
                width:
                double.infinity,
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
                        Icons
                            .arrow_back,
                        color:
                        Colors.white,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color:
                          Colors
                              .white,
                        ),
                      ),
                    ),
                    const SizedBox(
                        height: 10),
                    const Text(
                      'Ratings & Reviews',
                      style:
                      TextStyle(
                        color:
                        Colors
                            .white,
                        fontSize:
                        28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                        height: 4),
                    const Text(
                      'Customer feedback',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize:
                        13,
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
                      child: Column(
                        children: [
                          const Text(
                            '4.8',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize:
                              48,
                              fontWeight:
                              FontWeight
                                  .w700,
                            ),
                          ),

                          const SizedBox(
                              height:
                              8),

                          buildStars(5,
                              size:
                              22),

                          const SizedBox(
                              height:
                              8),

                          const Text(
                            'Based on 125 reviews',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),

                          const SizedBox(
                              height:
                              20),

                          ...ratingBreakdown
                              .map(
                                (item) =>
                                Padding(
                                  padding:
                                  const EdgeInsets.only(
                                    bottom:
                                    10,
                                  ),
                                  child:
                                  Row(
                                    children: [
                                      SizedBox(
                                        width:
                                        30,
                                        child:
                                        Text(
                                          '${item['stars']}★',
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF6B7280),
                                            fontSize:
                                            12,
                                          ),
                                        ),
                                      ),

                                      Expanded(
                                        child:
                                        ClipRRect(
                                          borderRadius:
                                          BorderRadius.circular(
                                              20),
                                          child:
                                          LinearProgressIndicator(
                                            value:
                                            (item['percentage']
                                            as double) /
                                                100,
                                            minHeight:
                                            8,
                                            backgroundColor:
                                            const Color(
                                                0xFFE5E7EB),
                                            valueColor:
                                            const AlwaysStoppedAnimation(
                                              Color(
                                                  0xFFF59E0B),
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(
                                          width:
                                          10),

                                      SizedBox(
                                        width:
                                        30,
                                        child:
                                        Text(
                                          item['count']
                                              .toString(),
                                          textAlign:
                                          TextAlign.end,
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF6B7280),
                                            fontSize:
                                            12,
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

                    const SizedBox(
                        height: 16),

                    ...reviews.map(
                          (review) =>
                          Padding(
                            padding:
                            const EdgeInsets.only(
                              bottom: 12,
                            ),
                            child:
                            buildCard(
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width:
                                        40,
                                        height:
                                        40,
                                        decoration:
                                        const BoxDecoration(
                                          color:
                                          Color(
                                              0xFFEEF2FF),
                                          shape:
                                          BoxShape.circle,
                                        ),
                                        child:
                                        const Icon(
                                          Icons
                                              .person,
                                          color:
                                          Color(
                                              0xFF6C5CE7),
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
                                            Text(
                                              review['residentName']
                                                  .toString(),
                                              style:
                                              const TextStyle(
                                                color:
                                                Color(
                                                    0xFF1F2937),
                                                fontWeight:
                                                FontWeight.w600,
                                              ),
                                            ),
                                            buildStars(
                                              review['rating']
                                              as int,
                                              size:
                                              14,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height:
                                      12),

                                  Text(
                                    review['comment']
                                        .toString(),
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                          0xFF1F2937),
                                      fontSize:
                                      13,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      12),

                                  Row(
                                    children: [
                                      const Icon(
                                        Icons
                                            .calendar_month,
                                        size:
                                        14,
                                        color:
                                        Color(
                                            0xFF9CA3AF),
                                      ),
                                      const SizedBox(
                                          width:
                                          4),
                                      Text(
                                        review['date']
                                            .toString(),
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF9CA3AF),
                                          fontSize:
                                          12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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