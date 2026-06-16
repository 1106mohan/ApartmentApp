import 'package:flutter/material.dart';

class ShiftHandoverScreen extends StatefulWidget {
  const ShiftHandoverScreen({super.key});

  @override
  State<ShiftHandoverScreen> createState() =>
      _ShiftHandoverScreenState();
}

class _ShiftHandoverScreenState
    extends State<ShiftHandoverScreen> {
  final TextEditingController notesController =
  TextEditingController();

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  void _completeHandover() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Shift handover completed',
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

  Widget _buildInfoCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(12),
        border: Border.all(
          color: const Color(
            0xFFE5E7EB,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildGuardRow({
    required String title,
    required String name,
    required Color backgroundColor,
    required Color iconColor,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius:
            BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.person,
            size: 20,
            color: iconColor,
          ),
        ),
        const SizedBox(width: 12),
        Column(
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
              name,
              style: const TextStyle(
                color:
                Color(0xFF1F2937),
                fontSize: 15,
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPendingItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(
          0xFFF8F9FD,
        ),
        borderRadius:
        BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 20,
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
                    Color(0xFF1F2937),
                    fontSize: 14,
                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color:
                    Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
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
                      0xFF6C5CE7,
                    ),
                    Color(
                      0xFF5B4CD4,
                    ),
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
                        context,
                      );
                    },
                    child:
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white70,
                            size: 20,
                          ),
                          SizedBox(
                            width: 8,
                          ),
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
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  const Text(
                    'Shift Handover',
                    style:
                    TextStyle(
                      color:
                      Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight
                          .w700,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    'Transfer responsibilities',
                    style:
                    TextStyle(
                      color:
                      Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child:
              SingleChildScrollView(
                padding:
                const EdgeInsets.all(
                  24,
                ),
                child: Column(
                  children: [
                    _buildInfoCard(
                      child: Column(
                        children: [
                          _buildGuardRow(
                            title:
                            'Current Guard',
                            name:
                            'Ramesh Kumar',
                            backgroundColor:
                            const Color(
                              0xFFEEF2FF,
                            ),
                            iconColor:
                            const Color(
                              0xFF6C5CE7,
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          _buildGuardRow(
                            title:
                            'Next Guard',
                            name:
                            'Suresh Singh',
                            backgroundColor:
                            const Color(
                              0xFFD1FAE5,
                            ),
                            iconColor:
                            const Color(
                              0xFF10B981,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    _buildInfoCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Pending Items',
                            style:
                            TextStyle(
                              color:
                              Color(
                                0xFF1F2937,
                              ),
                              fontSize:
                              18,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          _buildPendingItem(
                            icon:
                            Icons.groups,
                            iconColor:
                            const Color(
                              0xFFF59E0B,
                            ),
                            title:
                            'Pending Visitors',
                            subtitle:
                            '3 visitors awaiting approval',
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          _buildPendingItem(
                            icon: Icons
                                .inventory_2,
                            iconColor:
                            const Color(
                              0xFF6C5CE7,
                            ),
                            title:
                            'Pending Deliveries',
                            subtitle:
                            '2 deliveries to be collected',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    _buildInfoCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Notes',
                            style:
                            TextStyle(
                              color:
                              Color(
                                0xFF6B7280,
                              ),
                              fontSize:
                              14,
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              const Padding(
                                padding:
                                EdgeInsets.only(
                                  top: 8,
                                ),
                                child: Icon(
                                  Icons
                                      .description,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                  size:
                                  20,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                child:
                                TextField(
                                  controller:
                                  notesController,
                                  maxLines:
                                  4,
                                  decoration:
                                  const InputDecoration(
                                    hintText:
                                    'Important notes for next guard',
                                    border:
                                    InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton.icon(
                        onPressed:
                        _completeHandover,
                        icon:
                        const Icon(
                          Icons
                              .check_circle,
                          color:
                          Colors.white,
                        ),
                        label:
                        const Text(
                          'Complete Handover',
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
    );
  }
}