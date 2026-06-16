import 'package:flutter/material.dart';

class AcceptJobConfirmationScreen extends StatefulWidget {
  const AcceptJobConfirmationScreen({super.key});

  @override
  State<AcceptJobConfirmationScreen> createState() =>
      _AcceptJobConfirmationScreenState();
}

class _AcceptJobConfirmationScreenState
    extends State<AcceptJobConfirmationScreen> {
  final TextEditingController notesController =
  TextEditingController();

  TimeOfDay? arrivalTime;

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  Future<void> selectArrivalTime() async {
    final TimeOfDay? picked =
    await showTimePicker(
      context: context,
      initialTime:
      arrivalTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        arrivalTime = picked;
      });
    }
  }

  void handleConfirm() {
    if (arrivalTime == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter estimated arrival time',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
        Text('Job accepted successfully'),
      ),
    );

    Navigator.pop(context);
  }

  String getFormattedTime() {
    if (arrivalTime == null) {
      return '';
    }

    final hour =
    arrivalTime!.hourOfPeriod == 0
        ? 12
        : arrivalTime!.hourOfPeriod;

    final minute =
    arrivalTime!.minute
        .toString()
        .padLeft(2, '0');

    final period =
    arrivalTime!.period ==
        DayPeriod.am
        ? 'AM'
        : 'PM';

    return '$hour:$minute $period';
  }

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

  Widget buildSummaryRow(
      String label,
      String value,
      ) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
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
                        style: TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      'Accept Service Request',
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
                      'Confirm job acceptance',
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
                  children: [
                    buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Job Summary',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize:
                              18,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),

                          const SizedBox(
                              height: 16),

                          buildSummaryRow(
                            'Resident',
                            'Amit Sharma',
                          ),

                          const SizedBox(
                              height: 10),

                          buildSummaryRow(
                            'Flat',
                            'B-201',
                          ),

                          const SizedBox(
                              height: 10),

                          buildSummaryRow(
                            'Service',
                            'Plumbing',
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
                            'Estimated Arrival Time *',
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
                            selectArrivalTime,
                            borderRadius:
                            BorderRadius.circular(
                                10),
                            child:
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                                vertical:
                                14,
                              ),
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
                                      arrivalTime ==
                                          null
                                          ? 'Select arrival time'
                                          : getFormattedTime(),
                                      style:
                                      TextStyle(
                                        color: arrivalTime ==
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
                        height: 16),

                    buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Notes (Optional)',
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
                            notesController,
                            maxLines: 4,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Add any additional notes...',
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
                                      .description_outlined,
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
                        height: 24),

                    Row(
                      children: [
                        Expanded(
                          child:
                          OutlinedButton(
                            onPressed:
                                () {
                              Navigator.pop(
                                  context);
                            },
                            style:
                            OutlinedButton.styleFrom(
                              padding:
                              const EdgeInsets.symmetric(
                                vertical:
                                16,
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
                            const Text(
                              'Cancel',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF6B7280),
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
                            handleConfirm,
                            icon:
                            const Icon(
                              Icons
                                  .check_circle,
                            ),
                            label:
                            const Text(
                              'Confirm Accept',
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