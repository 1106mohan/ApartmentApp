import 'package:flutter/material.dart';

class SelectInviteesScreen extends StatefulWidget {
  const SelectInviteesScreen({super.key});

  @override
  State<SelectInviteesScreen> createState() =>
      _SelectInviteesScreenState();
}

class _SelectInviteesScreenState
    extends State<SelectInviteesScreen> {
  String invitationType = 'flats';
  String searchQuery = '';
  String selectedBlock = 'all';

  final List<String> selectedFlats = [];
  final List<String> selectedBlocks = [];

  final List<Map<String, dynamic>> flats = [
    {
      'number': 'A101',
      'resident': 'Mohan Kumar',
      'block': 'A'
    },
    {
      'number': 'A102',
      'resident': 'Rajesh Sharma',
      'block': 'A'
    },
    {
      'number': 'A103',
      'resident': 'Kumar Patel',
      'block': 'A'
    },
    {
      'number': 'A201',
      'resident': 'Suresh Reddy',
      'block': 'A'
    },
    {
      'number': 'A202',
      'resident': 'Sanjay Shah',
      'block': 'A'
    },
    {
      'number': 'B101',
      'resident': 'Priya Singh',
      'block': 'B'
    },
    {
      'number': 'B102',
      'resident': 'Mohan Iyer',
      'block': 'B'
    },
    {
      'number': 'B201',
      'resident': 'Priya Gupta',
      'block': 'B'
    },
    {
      'number': 'B202',
      'resident': 'Vikram Singh',
      'block': 'B'
    },
    {
      'number': 'B205',
      'resident': 'Arun Desai',
      'block': 'B'
    },
    {
      'number': 'C101',
      'resident': 'Sanjay Yadav',
      'block': 'C'
    },
    {
      'number': 'C102',
      'resident': 'Anjali Mehta',
      'block': 'C'
    },
    {
      'number': 'C201',
      'resident': 'Ravi Menon',
      'block': 'C'
    },
  ];

  Map<String, dynamic>? eventData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)?.settings.arguments;

    if (args is Map<String, dynamic>) {
      eventData = args;
    }
  }

  List<Map<String, dynamic>> get filteredFlats {
    return flats.where((flat) {
      final matchesSearch =
          flat['number']
              .toString()
              .toLowerCase()
              .contains(
            searchQuery.toLowerCase(),
          ) ||
              flat['resident']
                  .toString()
                  .toLowerCase()
                  .contains(
                searchQuery.toLowerCase(),
              );

      final matchesBlock =
          selectedBlock == 'all' ||
              flat['block'] == selectedBlock;

      return matchesSearch && matchesBlock;
    }).toList();
  }

  void toggleFlat(String flatNumber) {
    setState(() {
      if (selectedFlats.contains(flatNumber)) {
        selectedFlats.remove(flatNumber);
      } else {
        selectedFlats.add(flatNumber);
      }
    });
  }

  void toggleBlock(String block) {
    setState(() {
      if (selectedBlocks.contains(block)) {
        selectedBlocks.remove(block);
      } else {
        selectedBlocks.add(block);
      }
    });
  }

  void handleReview() {
    List<Map<String, dynamic>> invitedFlats = [];

    if (invitationType == 'all') {
      invitedFlats = flats;
    } else if (invitationType == 'blocks') {
      invitedFlats = flats
          .where(
            (f) => selectedBlocks.contains(
          f['block'],
        ),
      )
          .toList();
    } else {
      invitedFlats = flats
          .where(
            (f) => selectedFlats.contains(
          f['number'],
        ),
      )
          .toList();
    }

    final invitationData = {
      ...?eventData,
      'invitationType': invitationType,
      'selectedFlats': selectedFlats,
      'selectedBlocks': selectedBlocks,
      'invitedFlats': invitedFlats,
      'totalInvited':
      invitationType == 'all'
          ? 200
          : invitedFlats.length,
    };

    Navigator.pushNamed(
      context,
      '/invitation-preview',
      arguments: invitationData,
    );
  }

  bool get canProceed {
    return invitationType == 'all' ||
        (invitationType == 'blocks' &&
            selectedBlocks.isNotEmpty) ||
        (invitationType == 'flats' &&
            selectedFlats.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding:
              const EdgeInsets.only(
                bottom: 140,
              ),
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
                      96,
                    ),
                    decoration:
                    const BoxDecoration(
                      gradient:
                      LinearGradient(
                        begin:
                        Alignment.topLeft,
                        end:
                        Alignment
                            .bottomRight,
                        colors: [
                          Color(
                              0xFF6C5CE7),
                          Color(
                              0xFF5B4CD4),
                        ],
                      ),
                      borderRadius:
                      BorderRadius.only(
                        bottomLeft:
                        Radius.circular(
                            24),
                        bottomRight:
                        Radius.circular(
                            24),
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
                              ),
                              SizedBox(
                                  width:
                                  8),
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
                            height:
                            24),
                        const Text(
                          'Invite Residents ✨ UPDATED',
                          style:
                          TextStyle(
                            color:
                            Colors.white,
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
                          'Select who to invite - NEW VERSION',
                          style:
                          TextStyle(
                            color:
                            Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Transform.translate(
                    offset:
                    const Offset(
                        0, -64),
                    child: Padding(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal:
                        24,
                      ),
                      child: Column(
                        children: [
                          // Event Card
                          Container(
                            padding:
                            const EdgeInsets
                                .all(
                                20),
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
                                    0.1,
                                  ),
                                  blurRadius:
                                  10,
                                  offset:
                                  Offset(
                                      0,
                                      4),
                                ),
                              ],
                            ),
                            child:
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width:
                                      48,
                                      height:
                                      48,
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
                                        color:
                                        Color(
                                          0xFF6C5CE7,
                                        ),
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
                                            'Event Name',
                                            style:
                                            TextStyle(
                                              color:
                                              Color(
                                                0xFF6B7280,
                                              ),
                                              fontSize:
                                              12,
                                            ),
                                          ),
                                          Text(
                                            eventData?[
                                            'eventName'] ??
                                                'Birthday Party',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                    height:
                                    12),
                                const Divider(),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons
                                          .calendar_today,
                                      size:
                                      16,
                                      color:
                                      Color(
                                        0xFF6C5CE7,
                                      ),
                                    ),
                                    const SizedBox(
                                        width:
                                        6),
                                    Text(
                                      eventData?[
                                      'eventDate'] ??
                                          '20 June 2026',
                                    ),
                                    const SizedBox(
                                        width:
                                        20),
                                    const Icon(
                                      Icons
                                          .access_time,
                                      size:
                                      16,
                                      color:
                                      Color(
                                        0xFF6C5CE7,
                                      ),
                                    ),
                                    const SizedBox(
                                        width:
                                        6),
                                    Text(
                                      eventData?[
                                      'eventTime'] ??
                                          '6:00 PM',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                              height:
                              16),

                          // Invitation Type
                          Container(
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
                                  12),
                              border:
                              Border.all(
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                            ),
                            child:
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Send To *',
                                ),
                                const SizedBox(
                                    height:
                                    12),
                                ...[
                                  {
                                    'value':
                                    'all',
                                    'label':
                                    'Entire Apartment'
                                  },
                                  {
                                    'value':
                                    'blocks',
                                    'label':
                                    'Selected Blocks'
                                  },
                                  {
                                    'value':
                                    'flats',
                                    'label':
                                    'Selected Flats'
                                  }
                                ].map(
                                      (option) =>
                                      Container(
                                        margin:
                                        const EdgeInsets.only(
                                            bottom:
                                            8),
                                        decoration:
                                        BoxDecoration(
                                          color: invitationType ==
                                              option['value']
                                              ? const Color(
                                              0xFFEEF2FF)
                                              : const Color(
                                              0xFFF8F9FD),
                                          borderRadius:
                                          BorderRadius.circular(
                                              12),
                                          border:
                                          Border.all(
                                            color: invitationType ==
                                                option['value']
                                                ? const Color(
                                                0xFF6C5CE7)
                                                : const Color(
                                                0xFFE5E7EB),
                                            width:
                                            2,
                                          ),
                                        ),
                                        child:
                                        RadioListTile<
                                            String>(
                                          value:
                                          option[
                                          'value']!,
                                          groupValue:
                                          invitationType,
                                          activeColor:
                                          const Color(
                                            0xFF6C5CE7,
                                          ),
                                          title:
                                          Text(
                                            option[
                                            'label']!,
                                          ),
                                          onChanged:
                                              (
                                              value,
                                              ) {
                                            setState(
                                                    () {
                                                  invitationType =
                                                  value!;
                                                });
                                          },
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                              height:
                              16),

                          if (invitationType ==
                              'all')
                            _buildEntireApartment(),

                          if (invitationType ==
                              'blocks')
                            _buildBlocksSection(),

                          if (invitationType ==
                              'flats')
                            _buildFlatsSection(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (canProceed)
              Positioned(
                left: 24,
                right: 24,
                bottom: 20,
                child: Container(
                  padding:
                  const EdgeInsets
                      .all(16),
                  decoration:
                  BoxDecoration(
                    color:
                    Colors.white,
                    borderRadius:
                    BorderRadius
                        .circular(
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
                          0.10,
                        ),
                        blurRadius:
                        10,
                      ),
                    ],
                  ),
                  child:
                  ElevatedButton(
                    onPressed:
                    handleReview,
                    style:
                    ElevatedButton
                        .styleFrom(
                      backgroundColor:
                      const Color(
                          0xFF6C5CE7),
                      minimumSize:
                      const Size(
                        double.infinity,
                        56,
                      ),
                    ),
                    child:
                    const Text(
                      'Preview Invitations',
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEntireApartment() {
    return Container(
      padding:
      const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient:
        const LinearGradient(
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF5B4CD4),
          ],
        ),
        borderRadius:
        BorderRadius.circular(
            16),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.people,
            color: Colors.white,
            size: 60,
          ),
          const SizedBox(height: 12),
          const Text(
            'Entire Apartment',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'All residents will receive your invitation',
            textAlign:
            TextAlign.center,
            style: TextStyle(
              color:
              Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlocksSection() {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            12),
      ),
      child: Column(
        children: [
          ...['A', 'B', 'C', 'D']
              .map(
                (block) =>
                CheckboxListTile(
                  value:
                  selectedBlocks
                      .contains(
                      block),
                  title: Text(
                      'Block $block'),
                  activeColor:
                  const Color(
                    0xFF6C5CE7,
                  ),
                  onChanged: (_) =>
                      toggleBlock(
                          block),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlatsSection() {
    return Column(
      children: [
        TextField(
          decoration:
          const InputDecoration(
            hintText:
            'Search flat number',
            prefixIcon:
            Icon(Icons.search),
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<
            String>(
          value: selectedBlock,
          decoration:
          const InputDecoration(
            border:
            OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'all',
              child: Text(
                  'All Blocks'),
            ),
            DropdownMenuItem(
              value: 'A',
              child:
              Text('Block A'),
            ),
            DropdownMenuItem(
              value: 'B',
              child:
              Text('Block B'),
            ),
            DropdownMenuItem(
              value: 'C',
              child:
              Text('Block C'),
            ),
            DropdownMenuItem(
              value: 'D',
              child:
              Text('Block D'),
            ),
          ],
          onChanged: (value) {
            setState(() {
              selectedBlock =
              value!;
            });
          },
        ),
        const SizedBox(height: 16),
        ...filteredFlats.map(
              (flat) {
            final isSelected =
            selectedFlats
                .contains(
              flat['number'],
            );

            return Container(
              margin:
              const EdgeInsets.only(
                bottom: 12,
              ),
              decoration:
              BoxDecoration(
                color: isSelected
                    ? const Color(
                    0xFFEEF2FF)
                    : Colors.white,
                borderRadius:
                BorderRadius.circular(
                    12),
                border:
                Border.all(
                  color: isSelected
                      ? const Color(
                      0xFF6C5CE7)
                      : const Color(
                      0xFFE5E7EB),
                  width: 2,
                ),
              ),
              child: CheckboxListTile(
                value: isSelected,
                activeColor:
                const Color(
                  0xFF6C5CE7,
                ),
                title: Text(
                  '${flat['number']} - ${flat['resident']}',
                ),
                secondary:
                isSelected
                    ? const Icon(
                  Icons
                      .check_circle,
                  color:
                  Color(
                    0xFF6C5CE7,
                  ),
                )
                    : null,
                onChanged: (_) {
                  toggleFlat(
                    flat[
                    'number'],
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}