import 'package:flutter/material.dart';

class AvailabilityManagementScreen extends StatefulWidget {
  const AvailabilityManagementScreen({super.key});

  @override
  State<AvailabilityManagementScreen> createState() =>
      _AvailabilityManagementScreenState();
}

class _AvailabilityManagementScreenState
    extends State<AvailabilityManagementScreen> {
  bool vacationMode = false;
  bool emergencyAvailable = true;

  final List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  List<int> selectedDays = [
    0,
    1,
    2,
    3,
    4,
  ];

  TimeOfDay startTime =
  const TimeOfDay(hour: 9, minute: 0);

  TimeOfDay endTime =
  const TimeOfDay(hour: 18, minute: 0);

  void toggleDay(int index) {
    setState(() {
      if (selectedDays.contains(index)) {
        selectedDays.remove(index);
      } else {
        selectedDays.add(index);
      }
    });
  }

  Future<void> selectStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: startTime,
    );

    if (picked != null) {
      setState(() {
        startTime = picked;
      });
    }
  }

  Future<void> selectEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: endTime,
    );

    if (picked != null) {
      setState(() {
        endTime = picked;
      });
    }
  }

  String formatTime(TimeOfDay time) {
    final hour =
    time.hourOfPeriod == 0
        ? 12
        : time.hourOfPeriod;

    final minute =
    time.minute.toString().padLeft(2, '0');

    final period =
    time.period == DayPeriod.am
        ? 'AM'
        : 'PM';

    return '$hour:$minute $period';
  }

  void handleSave() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Availability schedule saved successfully',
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
                      'Availability',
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
                      'Manage your schedule',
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
                          const Row(
                            children: [
                              Icon(
                                Icons.calendar_month,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                              SizedBox(
                                  width:
                                  8),
                              Text(
                                'Working Days',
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
                              height: 16),

                          ...List.generate(
                            days.length,
                                (index) {
                              final selected =
                              selectedDays
                                  .contains(
                                  index);

                              return Padding(
                                padding:
                                const EdgeInsets.only(
                                  bottom:
                                  8,
                                ),
                                child:
                                SizedBox(
                                  width:
                                  double.infinity,
                                  child:
                                  OutlinedButton(
                                    onPressed:
                                        () {
                                      toggleDay(
                                          index);
                                    },
                                    style:
                                    OutlinedButton.styleFrom(
                                      backgroundColor:
                                      selected
                                          ? const Color(
                                          0xFFEEF2FF)
                                          : Colors.white,
                                      side:
                                      BorderSide(
                                        color: selected
                                            ? const Color(
                                            0xFF6C5CE7)
                                            : const Color(
                                            0xFFE5E7EB),
                                        width:
                                        2,
                                      ),
                                      padding:
                                      const EdgeInsets.symmetric(
                                        vertical:
                                        14,
                                      ),
                                    ),
                                    child:
                                    Text(
                                      days[
                                      index],
                                      style:
                                      TextStyle(
                                        color: selected
                                            ? const Color(
                                            0xFF6C5CE7)
                                            : const Color(
                                            0xFF6B7280),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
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
                          const Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                color: Color(
                                    0xFF6C5CE7),
                              ),
                              SizedBox(
                                  width:
                                  8),
                              Text(
                                'Working Hours',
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
                              height: 16),

                          Row(
                            children: [
                              Expanded(
                                child:
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Start Time',
                                    ),
                                    const SizedBox(
                                        height:
                                        8),
                                    InkWell(
                                      onTap:
                                      selectStartTime,
                                      child:
                                      Container(
                                        padding:
                                        const EdgeInsets.all(
                                            12),
                                        decoration:
                                        BoxDecoration(
                                          color: const Color(
                                              0xFFF8F9FD),
                                          borderRadius:
                                          BorderRadius.circular(
                                              10),
                                          border:
                                          Border.all(
                                            color: const Color(
                                                0xFFE5E7EB),
                                          ),
                                        ),
                                        child:
                                        Text(
                                          formatTime(
                                              startTime),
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
                                      'End Time',
                                    ),
                                    const SizedBox(
                                        height:
                                        8),
                                    InkWell(
                                      onTap:
                                      selectEndTime,
                                      child:
                                      Container(
                                        padding:
                                        const EdgeInsets.all(
                                            12),
                                        decoration:
                                        BoxDecoration(
                                          color: const Color(
                                              0xFFF8F9FD),
                                          borderRadius:
                                          BorderRadius.circular(
                                              10),
                                          border:
                                          Border.all(
                                            color: const Color(
                                                0xFFE5E7EB),
                                          ),
                                        ),
                                        child:
                                        Text(
                                          formatTime(
                                              endTime),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.warning_amber_rounded,
                                color: Color(
                                    0xFFF59E0B),
                              ),
                              const SizedBox(
                                  width:
                                  8),
                              const Expanded(
                                child:
                                Text(
                                  'Vacation Mode',
                                  style:
                                  TextStyle(
                                    fontSize:
                                    16,
                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),
                              ),
                              Switch(
                                value:
                                vacationMode,
                                activeColor:
                                const Color(
                                    0xFFF59E0B),
                                onChanged:
                                    (
                                    value,
                                    ) {
                                  setState(
                                        () {
                                      vacationMode =
                                          value;
                                    },
                                  );
                                },
                              ),
                            ],
                          ),

                          Text(
                            vacationMode
                                ? 'You won\'t receive new service requests'
                                : 'Enable when you\'re unavailable',
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildCard(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.warning_amber_rounded,
                                color: Color(
                                    0xFFEF4444),
                              ),
                              const SizedBox(
                                  width:
                                  8),
                              const Expanded(
                                child:
                                Text(
                                  'Emergency Availability',
                                  style:
                                  TextStyle(
                                    fontSize:
                                    16,
                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),
                              ),
                              Switch(
                                value:
                                emergencyAvailable,
                                activeColor:
                                const Color(
                                    0xFF10B981),
                                onChanged:
                                    (
                                    value,
                                    ) {
                                  setState(
                                        () {
                                      emergencyAvailable =
                                          value;
                                    },
                                  );
                                },
                              ),
                            ],
                          ),

                          Text(
                            emergencyAvailable
                                ? 'Available for emergency calls 24/7'
                                : 'Not available for emergencies',
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6B7280),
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
                        handleSave,
                        icon:
                        const Icon(
                          Icons.save,
                        ),
                        label:
                        const Text(
                          'Save Schedule',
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
                            vertical: 16,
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