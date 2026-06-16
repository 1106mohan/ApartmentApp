import 'package:flutter/material.dart';

class VendorSupportScreen extends StatefulWidget {
  const VendorSupportScreen({super.key});

  @override
  State<VendorSupportScreen> createState() =>
      _VendorSupportScreenState();
}

class _VendorSupportScreenState
    extends State<VendorSupportScreen> {
  final TextEditingController
  ticketSubjectController =
  TextEditingController();

  final TextEditingController
  ticketDescriptionController =
  TextEditingController();

  final List<Map<String, String>> faqs = [
    {
      "question":
      "How do I accept a service request?",
      "answer":
      "Go to Requests tab, view pending requests, and click Accept button.",
    },
    {
      "question":
      "How do I update my availability?",
      "answer":
      "Go to Profile > Availability Management to set your working hours and days.",
    },
    {
      "question":
      "How do I receive payments?",
      "answer":
      "Payments are processed automatically after job completion and resident confirmation.",
    },
  ];

  @override
  void dispose() {
    ticketSubjectController.dispose();
    ticketDescriptionController.dispose();
    super.dispose();
  }

  void submitTicket() {
    if (ticketSubjectController.text
        .trim()
        .isEmpty ||
        ticketDescriptionController.text
            .trim()
            .isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill in all fields',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Support ticket submitted successfully',
        ),
      ),
    );

    setState(() {
      ticketSubjectController.clear();
      ticketDescriptionController
          .clear();
    });
  }

  Widget buildContactCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(12),
      child: Container(
        padding:
        const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(
              12),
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
          children: [
            Container(
              width: 48,
              height: 48,
              decoration:
              BoxDecoration(
                color: const Color(
                    0xFFEEF2FF),
                borderRadius:
                BorderRadius
                    .circular(
                    12),
              ),
              child: Icon(
                icon,
                color:
                const Color(
                    0xFF6C5CE7),
              ),
            ),
            const SizedBox(
                height: 8),
            Text(
              title,
              textAlign:
              TextAlign.center,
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
    );
  }

  Widget buildSectionCard(
      Widget child) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            12),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(
              0.05,
            ),
            blurRadius: 8,
            offset:
            const Offset(0, 2),
          ),
        ],
      ),
      child: child,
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
                  40,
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
                      'Support & Help',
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
                      'Get assistance',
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
                    buildSectionCard(
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons
                                    .help_outline,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                              SizedBox(
                                  width:
                                  8),
                              Text(
                                'FAQs',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                      0xFF1F2937),
                                  fontSize:
                                  18,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height:
                              16),

                          ...faqs
                              .asMap()
                              .entries
                              .map(
                                (entry) =>
                                Container(
                                  padding:
                                  const EdgeInsets.only(
                                      bottom:
                                      12),
                                  margin:
                                  const EdgeInsets.only(
                                      bottom:
                                      12),
                                  decoration:
                                  BoxDecoration(
                                    border:
                                    entry.key ==
                                        faqs.length -
                                            1
                                        ? null
                                        : const Border(
                                      bottom:
                                      BorderSide(
                                        color:
                                        Color(
                                            0xFFE5E7EB),
                                      ),
                                    ),
                                  ),
                                  child:
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.value[
                                        'question'] ??
                                            '',
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF1F2937),
                                          fontSize:
                                          14,
                                          fontWeight:
                                          FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(
                                          height:
                                          4),
                                      Text(
                                        entry.value[
                                        'answer'] ??
                                            '',
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF6B7280),
                                          fontSize:
                                          13,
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

                    Row(
                      children: [
                        Expanded(
                          child:
                          buildContactCard(
                            icon:
                            Icons.phone,
                            title:
                            'Contact Manager',
                            onTap: () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    'Contact Manager',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child:
                          buildContactCard(
                            icon: Icons
                                .apartment,
                            title:
                            'Contact Apartment',
                            onTap: () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    'Contact Apartment',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 16),

                    buildSectionCard(
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons
                                    .description,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                              SizedBox(
                                  width:
                                  8),
                              Text(
                                'Raise Support Ticket',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                      0xFF1F2937),
                                  fontSize:
                                  18,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height:
                              16),

                          const Text(
                            'Subject *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),

                          const SizedBox(
                              height: 8),

                          TextField(
                            controller:
                            ticketSubjectController,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Enter ticket subject',
                              filled:
                              true,
                              fillColor:
                              const Color(
                                  0xFFF8F9FD),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                                borderSide:
                                const BorderSide(
                                  color: Color(
                                      0xFFE5E7EB),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height:
                              16),

                          const Text(
                            'Description *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),

                          const SizedBox(
                              height: 8),

                          TextField(
                            controller:
                            ticketDescriptionController,
                            maxLines: 4,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Describe your issue...',
                              filled:
                              true,
                              fillColor:
                              const Color(
                                  0xFFF8F9FD),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                                borderSide:
                                const BorderSide(
                                  color: Color(
                                      0xFFE5E7EB),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height:
                              16),

                          SizedBox(
                            width:
                            double.infinity,
                            child:
                            ElevatedButton.icon(
                              onPressed:
                              submitTicket,
                              icon:
                              const Icon(
                                Icons.send,
                              ),
                              label:
                              const Text(
                                'Submit Ticket',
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
                                  14,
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
            ],
          ),
        ),
      ),
    );
  }
}