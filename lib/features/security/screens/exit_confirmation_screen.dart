import 'package:flutter/material.dart';

class ExitConfirmationScreen extends StatefulWidget {
  const ExitConfirmationScreen({super.key});

  @override
  State<ExitConfirmationScreen> createState() =>
      _ExitConfirmationScreenState();
}

class _ExitConfirmationScreenState
    extends State<ExitConfirmationScreen> {
  String get currentTime {
    final now = DateTime.now();

    int hour = now.hour;
    final minute =
    now.minute.toString().padLeft(2, '0');
    final period =
    hour >= 12 ? 'PM' : 'AM';

    hour = hour % 12;
    if (hour == 0) hour = 12;

    return '$hour:$minute $period';
  }

  void _confirmExit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Visitor Exit Recorded',
        ),
      ),
    );

    Future.delayed(
      const Duration(milliseconds: 500),
          () {
        if (mounted) {
          Navigator.pop(context);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final arguments =
    ModalRoute.of(context)?.settings.arguments
    as Map<String, dynamic>?;

    final String visitorName =
        arguments?['name'] ?? 'Rajesh Kumar';

    final String flatNumber =
        arguments?['flat'] ?? 'A101';

    final String entryTime =
        arguments?['entryTime'] ?? '10:30 AM';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  16,
                  24,
                  96,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft:
                    Radius.circular(24),
                    bottomRight:
                    Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      borderRadius:
                      BorderRadius.circular(
                        8,
                      ),
                      child: const Padding(
                        padding:
                        EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.arrow_back,
                              color:
                              Colors.white70,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Back',
                              style: TextStyle(
                                color: Colors
                                    .white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Visitor Exit',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Confirm exit details',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -64),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding:
                        const EdgeInsets.all(
                          24,
                        ),
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(
                            16,
                          ),
                          border: Border.all(
                            color:
                            const Color(
                              0xFFE5E7EB,
                            ),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color(
                                0x14000000,
                              ),
                              blurRadius:
                              12,
                              offset:
                              Offset(
                                0,
                                4,
                              ),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _InfoTile(
                              icon:
                              Icons.person,
                              iconBg:
                              const Color(
                                0xFFEEF2FF,
                              ),
                              iconColor:
                              const Color(
                                0xFF6C5CE7,
                              ),
                              title:
                              'Visitor Name',
                              value:
                              visitorName,
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _InfoTile(
                              icon: Icons
                                  .home_outlined,
                              iconBg:
                              const Color(
                                0xFFEEF2FF,
                              ),
                              iconColor:
                              const Color(
                                0xFF6C5CE7,
                              ),
                              title:
                              'Flat Number',
                              value:
                              flatNumber,
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _InfoTile(
                              icon: Icons
                                  .access_time,
                              iconBg:
                              const Color(
                                0xFFEEF2FF,
                              ),
                              iconColor:
                              const Color(
                                0xFF6C5CE7,
                              ),
                              title:
                              'Entry Time',
                              value:
                              entryTime,
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _InfoTile(
                              icon: Icons
                                  .access_time,
                              iconBg:
                              const Color(
                                0xFFD1FAE5,
                              ),
                              iconColor:
                              const Color(
                                0xFF10B981,
                              ),
                              title:
                              'Exit Time',
                              value:
                              currentTime,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton.icon(
                          onPressed:
                          _confirmExit,
                          icon:
                          const Icon(
                            Icons
                                .check_circle,
                            color:
                            Colors.white,
                          ),
                          label:
                          const Text(
                            'Confirm Exit',
                          ),
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(
                              0xFF10B981,
                            ),
                            foregroundColor:
                            Colors.white,
                            elevation:
                            8,
                            shadowColor:
                            const Color(
                              0x4010B981,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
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
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius:
            BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor,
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
                title,
                style: const TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color:
                  Color(0xFF1F2937),
                  fontSize: 16,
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
}