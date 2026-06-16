import 'package:flutter/material.dart';

class ResidentEventsScreen extends StatefulWidget {
  const ResidentEventsScreen({super.key});

  @override
  State<ResidentEventsScreen> createState() =>
      _ResidentEventsScreenState();
}

class _ResidentEventsScreenState
    extends State<ResidentEventsScreen> {
  final List<Map<String, dynamic>> upcomingEvents = [
    {
      'id': 1,
      'name': 'Holi Celebration',
      'host': 'Community Event',
      'date': 'Mar 15, 2024',
      'time': '5:00 PM',
      'attendees': 45,
      'description':
      'Join us for Holi celebration',
    },
    {
      'id': 2,
      'name': 'Yoga Session',
      'host': 'Wellness Club',
      'date': 'Every Sunday',
      'time': '7:00 AM',
      'attendees': 12,
      'description':
      'Weekly yoga and meditation',
    },
  ];

  final List<Map<String, dynamic>> pastEvents = [
    {
      'id': 3,
      'name':
      'Republic Day Celebration',
      'host': 'Community Event',
      'date': 'Jan 26, 2024',
      'attendees': 80,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      floatingActionButton:
      Container(
        width: 56,
        height: 56,
        decoration:
        const BoxDecoration(
          shape: BoxShape.circle,
          gradient:
          LinearGradient(
            begin:
            Alignment.topLeft,
            end: Alignment
                .bottomRight,
            colors: [
              Color(
                  0xFF6C5CE7),
              Color(
                  0xFF5B4CD4),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color:
              Color.fromRGBO(
                108,
                92,
                231,
                0.30,
              ),
              blurRadius: 12,
              offset:
              Offset(0, 4),
            ),
          ],
        ),
        child:
        FloatingActionButton(
          elevation: 0,
          backgroundColor:
          Colors.transparent,
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/create-private-event',
            );
          },
          child: const Icon(
            Icons.add,
            color:
            Colors.white,
            size: 28,
          ),
        ),
      ),

      body: SafeArea(
        child:
        SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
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
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child:
                      const Row(
                        mainAxisSize:
                        MainAxisSize
                            .min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white70,
                            size: 20,
                          ),
                          SizedBox(
                              width:
                              8),
                          Text(
                            'Back',
                            style:
                            TextStyle(
                              color: Colors
                                  .white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                        height:
                        24),
                    const Text(
                      'Events',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                        fontSize:
                        28,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                    const SizedBox(
                        height:
                        6),
                    const Text(
                      'Community events and gatherings',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize:
                        14,
                      ),
                    ),
                  ],
                ),
              ),

              // Upcoming Events
              Padding(
                padding:
                const EdgeInsets
                    .fromLTRB(
                  24,
                  24,
                  24,
                  0,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    const Text(
                      'Upcoming Events',
                      style:
                      TextStyle(
                        color: Color(
                            0xFF1F2937),
                        fontSize:
                        20,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                        height:
                        16),

                    ...upcomingEvents
                        .map(
                          (event) =>
                          Container(
                            margin:
                            const EdgeInsets
                                .only(
                              bottom:
                              12,
                            ),
                            padding:
                            const EdgeInsets
                                .all(
                                16),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors
                                  .white,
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
                            Row(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [
                                Container(
                                  width:
                                  56,
                                  height:
                                  56,
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFEEF2FF),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child:
                                  const Icon(
                                    Icons
                                        .calendar_month,
                                    color: Color(
                                        0xFF6C5CE7),
                                    size:
                                    28,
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
                                        event[
                                        'name'],
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF1F2937),
                                          fontSize:
                                          16,
                                          fontWeight:
                                          FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(
                                          height:
                                          4),
                                      Text(
                                        event[
                                        'host'],
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF6B7280),
                                          fontSize:
                                          13,
                                        ),
                                      ),
                                      const SizedBox(
                                          height:
                                          8),
                                      Text(
                                        event[
                                        'description'],
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF6B7280),
                                          fontSize:
                                          13,
                                        ),
                                      ),
                                      const SizedBox(
                                          height:
                                          8),
                                      Wrap(
                                        spacing:
                                        12,
                                        runSpacing:
                                        6,
                                        children: [
                                          Row(
                                            mainAxisSize:
                                            MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons.calendar_month,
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
                                                event[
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
                                          Row(
                                            mainAxisSize:
                                            MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons.access_time,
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
                                                event[
                                                'time'],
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
                                          Row(
                                            mainAxisSize:
                                            MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons.people,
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
                                                '${event['attendees']} attending',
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
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                    ),
                  ],
                ),
              ),

              // Past Events
              Padding(
                padding:
                const EdgeInsets
                    .all(24),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    const Text(
                      'Past Events',
                      style:
                      TextStyle(
                        color: Color(
                            0xFF1F2937),
                        fontSize:
                        20,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                    const SizedBox(
                        height:
                        16),

                    ...pastEvents.map(
                          (event) =>
                          Opacity(
                            opacity:
                            0.75,
                            child:
                            Container(
                              margin:
                              const EdgeInsets
                                  .only(
                                bottom:
                                12,
                              ),
                              padding:
                              const EdgeInsets
                                  .all(
                                  16),
                              decoration:
                              BoxDecoration(
                                color: Colors
                                    .white,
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
                              Row(
                                children: [
                                  Container(
                                    width:
                                    56,
                                    height:
                                    56,
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                          0xFFF3F4F6),
                                      borderRadius:
                                      BorderRadius.circular(
                                          12),
                                    ),
                                    child:
                                    const Icon(
                                      Icons
                                          .calendar_month,
                                      color:
                                      Color(
                                        0xFF9CA3AF,
                                      ),
                                      size:
                                      28,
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
                                          event[
                                          'name'],
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF1F2937),
                                            fontSize:
                                            16,
                                            fontWeight:
                                            FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(
                                            height:
                                            4),
                                        Text(
                                          event[
                                          'host'],
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF6B7280),
                                            fontSize:
                                            13,
                                          ),
                                        ),
                                        const SizedBox(
                                            height:
                                            8),
                                        Text(
                                          '${event['date']} • ${event['attendees']} attended',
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