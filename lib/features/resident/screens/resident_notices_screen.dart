import 'package:flutter/material.dart';

class ResidentNoticesScreen extends StatefulWidget {
  const ResidentNoticesScreen({super.key});

  @override
  State<ResidentNoticesScreen> createState() =>
      _ResidentNoticesScreenState();
}

class _ResidentNoticesScreenState
    extends State<ResidentNoticesScreen> {
  final List<Map<String, dynamic>> notices = [
    {
      'id': 1,
      'title': 'Water Supply Timing Change',
      'description':
      'Water supply timing has been changed. New timings: 6 AM - 9 AM and 6 PM - 9 PM',
      'createdBy': 'Management',
      'date': 'Jun 8, 2024',
      'priority': 'important',
    },
    {
      'id': 2,
      'title': 'Society Meeting',
      'description':
      'Monthly society meeting scheduled for June 15th at 6:00 PM in the community hall',
      'createdBy': 'Secretary',
      'date': 'Jun 5, 2024',
      'priority': 'important',
    },
    {
      'id': 3,
      'title': 'Parking Area Cleaning',
      'description':
      'Parking area will be cleaned on Sunday. Please remove your vehicles.',
      'createdBy': 'Management',
      'date': 'Jun 3, 2024',
      'priority': 'normal',
    },
    {
      'id': 4,
      'title': 'Festival Celebration',
      'description':
      'Holi celebration will be organized on March 15th. All residents are invited.',
      'createdBy': 'Cultural Committee',
      'date': 'Jun 1, 2024',
      'priority': 'normal',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final importantNotices = notices
        .where(
          (notice) =>
      notice['priority'] ==
          'important',
    )
        .toList();

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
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
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color:
                            Colors.white70,
                            size: 20,
                          ),
                          SizedBox(
                              width: 8),
                          Text(
                            'Back',
                            style:
                            TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                        height: 24),
                    const Text(
                      'Notices',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                        height: 6),
                    const Text(
                      'Important announcements',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Important Notices
              if (importantNotices
                  .isNotEmpty)
                Padding(
                  padding:
                  const EdgeInsets
                      .fromLTRB(
                    24,
                    24,
                    24,
                    24,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons
                                .warning_amber_rounded,
                            color: Color(
                                0xFFF59E0B),
                            size: 22,
                          ),
                          SizedBox(
                              width: 8),
                          Text(
                            'Important Notices',
                            style:
                            TextStyle(
                              color:
                              Color(
                                0xFF1F2937,
                              ),
                              fontSize:
                              20,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                          height: 16),

                      ...importantNotices
                          .map(
                            (notice) =>
                            InkWell(
                              borderRadius:
                              BorderRadius.circular(
                                  16),
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/notice-details',
                                  arguments:
                                  notice,
                                );
                              },
                              child:
                              Container(
                                width:
                                double.infinity,
                                margin:
                                const EdgeInsets.only(
                                  bottom:
                                  12,
                                ),
                                padding:
                                const EdgeInsets.all(
                                  16,
                                ),
                                decoration:
                                BoxDecoration(
                                  gradient:
                                  const LinearGradient(
                                    begin:
                                    Alignment.topLeft,
                                    end:
                                    Alignment.bottomRight,
                                    colors: [
                                      Color(
                                          0xFFFEF3C7),
                                      Color(
                                          0xFFFDE68A),
                                    ],
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                      16),
                                  border:
                                  Border.all(
                                    color:
                                    const Color(
                                        0xFFF59E0B),
                                    width:
                                    2,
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
                                child:
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child:
                                          Text(
                                            notice[
                                            'title'],
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xFF92400E,
                                              ),
                                              fontSize:
                                              16,
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                          const EdgeInsets.symmetric(
                                            horizontal:
                                            8,
                                            vertical:
                                            4,
                                          ),
                                          decoration:
                                          BoxDecoration(
                                            color:
                                            const Color(
                                                0xFFF59E0B),
                                            borderRadius:
                                            BorderRadius.circular(
                                                8),
                                          ),
                                          child:
                                          const Text(
                                            'Important',
                                            style:
                                            TextStyle(
                                              color:
                                              Colors.white,
                                              fontSize:
                                              11,
                                              fontWeight:
                                              FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                        height:
                                        8),
                                    Text(
                                      notice[
                                      'description'],
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF92400E,
                                        ),
                                        fontSize:
                                        13,
                                      ),
                                    ),
                                    const SizedBox(
                                        height:
                                        10),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons
                                              .notifications,
                                          size:
                                          14,
                                          color:
                                          Color(
                                            0xFFD97706,
                                          ),
                                        ),
                                        const SizedBox(
                                            width:
                                            4),
                                        Text(
                                          notice[
                                          'date'],
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                              0xFFD97706,
                                            ),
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

              // All Notices
              Padding(
                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    const Text(
                      'All Notices',
                      style:
                      TextStyle(
                        color: Color(
                            0xFF1F2937),
                        fontSize: 20,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    ...notices.map(
                          (notice) =>
                          InkWell(
                            borderRadius:
                            BorderRadius.circular(
                                16),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/notice-details',
                                arguments:
                                notice,
                              );
                            },
                            child:
                            Container(
                              width:
                              double.infinity,
                              margin:
                              const EdgeInsets.only(
                                bottom:
                                12,
                              ),
                              padding:
                              const EdgeInsets.all(
                                16,
                              ),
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
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child:
                                        Text(
                                          notice[
                                          'title'],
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
                                      ),
                                      Container(
                                        padding:
                                        const EdgeInsets.symmetric(
                                          horizontal:
                                          8,
                                          vertical:
                                          4,
                                        ),
                                        decoration:
                                        BoxDecoration(
                                          color: notice[
                                          'priority'] ==
                                              'important'
                                              ? const Color(
                                              0xFFFEF3C7)
                                              : const Color(
                                              0xFFEEF2FF),
                                          borderRadius:
                                          BorderRadius.circular(
                                              8),
                                        ),
                                        child:
                                        Text(
                                          notice[
                                          'priority'] ==
                                              'important'
                                              ? 'Important'
                                              : 'Normal',
                                          style:
                                          TextStyle(
                                            color: notice['priority'] ==
                                                'important'
                                                ? const Color(
                                                0xFF92400E)
                                                : const Color(
                                                0xFF6C5CE7),
                                            fontSize:
                                            11,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                      height:
                                      8),

                                  Text(
                                    notice[
                                    'description'],
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF6B7280,
                                      ),
                                      fontSize:
                                      13,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      10),

                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons
                                                .notifications,
                                            size:
                                            14,
                                            color:
                                            Color(
                                              0xFF9CA3AF,
                                            ),
                                          ),
                                          const SizedBox(
                                              width:
                                              4),
                                          Text(
                                            notice[
                                            'date'],
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                0xFF9CA3AF,
                                              ),
                                              fontSize:
                                              12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        'By ${notice['createdBy']}',
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                            0xFF9CA3AF,
                                          ),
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

                    const SizedBox(
                        height: 30),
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