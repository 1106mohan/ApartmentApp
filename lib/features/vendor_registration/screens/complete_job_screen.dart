import 'package:flutter/material.dart';

class CompleteJobScreen extends StatefulWidget {
  const CompleteJobScreen({super.key});

  @override
  State<CompleteJobScreen> createState() =>
      _CompleteJobScreenState();
}

class _CompleteJobScreenState
    extends State<CompleteJobScreen> {
  final TextEditingController completionNotesController =
  TextEditingController();

  final TextEditingController materialsUsedController =
  TextEditingController();

  TimeOfDay? completionTime;

  @override
  void dispose() {
    completionNotesController.dispose();
    materialsUsedController.dispose();
    super.dispose();
  }

  Future<void> selectCompletionTime() async {
    final TimeOfDay? picked =
    await showTimePicker(
      context: context,
      initialTime:
      completionTime ??
          TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        completionTime = picked;
      });
    }
  }

  String getFormattedTime() {
    if (completionTime == null) {
      return '';
    }

    final hour =
    completionTime!.hourOfPeriod == 0
        ? 12
        : completionTime!.hourOfPeriod;

    final minute =
    completionTime!.minute
        .toString()
        .padLeft(2, '0');

    final period =
    completionTime!.period ==
        DayPeriod.am
        ? 'AM'
        : 'PM';

    return '$hour:$minute $period';
  }

  void handleSubmit() {
    if (completionNotesController.text
        .trim()
        .isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please add completion notes',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Job completed successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildCard({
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
                      'Complete Service',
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
                      'Submit completion details',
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
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Completion Notes *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),
                          const SizedBox(
                              height: 10),
                          TextField(
                            controller:
                            completionNotesController,
                            maxLines: 4,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Describe the work completed...',
                              prefixIcon:
                              const Padding(
                                padding:
                                EdgeInsets.only(
                                  bottom:
                                  60,
                                ),
                                child:
                                Icon(
                                  Icons
                                      .description,
                                  color: Color(
                                      0xFF9CA3AF),
                                ),
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Materials Used',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),
                          const SizedBox(
                              height: 10),
                          TextField(
                            controller:
                            materialsUsedController,
                            maxLines: 3,
                            decoration:
                            InputDecoration(
                              hintText:
                              'List materials used...',
                              prefixIcon:
                              const Padding(
                                padding:
                                EdgeInsets.only(
                                  bottom:
                                  40,
                                ),
                                child:
                                Icon(
                                  Icons
                                      .inventory_2,
                                  color: Color(
                                      0xFF9CA3AF),
                                ),
                              ),
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Upload Completion Photos',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),
                          const SizedBox(
                              height: 12),
                          OutlinedButton(
                            onPressed:
                                () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    'Photo upload integration pending',
                                  ),
                                ),
                              );
                            },
                            style:
                            OutlinedButton.styleFrom(
                              minimumSize:
                              const Size(
                                double.infinity,
                                120,
                              ),
                              side:
                              const BorderSide(
                                color: Color(
                                    0xFFE5E7EB),
                                width: 2,
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    12),
                              ),
                            ),
                            child:
                            const Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons
                                      .upload,
                                  size:
                                  36,
                                  color: Color(
                                      0xFF9CA3AF),
                                ),
                                SizedBox(
                                    height:
                                    8),
                                Text(
                                  'Upload before/after photos',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                        0xFF6B7280),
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
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Completion Time',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),
                          const SizedBox(
                              height: 10),
                          InkWell(
                            onTap:
                            selectCompletionTime,
                            borderRadius:
                            BorderRadius.circular(
                                10),
                            child:
                            Container(
                              padding:
                              const EdgeInsets.all(
                                  14),
                              decoration:
                              BoxDecoration(
                                border:
                                Border.all(
                                  color:
                                  const Color(
                                      0xFFE5E7EB),
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                              child:
                              Row(
                                children: [
                                  const Icon(
                                    Icons
                                        .access_time,
                                    color:
                                    Color(
                                        0xFF9CA3AF),
                                  ),
                                  const SizedBox(
                                      width:
                                      10),
                                  Expanded(
                                    child:
                                    Text(
                                      completionTime ==
                                          null
                                          ? 'Select completion time'
                                          : getFormattedTime(),
                                      style:
                                      TextStyle(
                                        color: completionTime ==
                                            null
                                            ? const Color(
                                            0xFF9CA3AF)
                                            : const Color(
                                            0xFF1F2937),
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
                        height: 24),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton.icon(
                        onPressed:
                        handleSubmit,
                        icon:
                        const Icon(
                          Icons
                              .check_circle,
                        ),
                        label:
                        const Text(
                          'Submit Completion',
                        ),
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF10B981),
                          foregroundColor:
                          Colors.white,
                          elevation:
                          4,
                          shadowColor:
                          const Color(
                              0xFF10B981),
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