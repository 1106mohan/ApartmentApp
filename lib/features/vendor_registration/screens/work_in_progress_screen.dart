import 'package:flutter/material.dart';

class WorkInProgressScreen extends StatefulWidget {
  const WorkInProgressScreen({super.key});

  @override
  State<WorkInProgressScreen> createState() =>
      _WorkInProgressScreenState();
}

class _WorkInProgressScreenState
    extends State<WorkInProgressScreen> {
  final TextEditingController notesController =
  TextEditingController();

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  void saveProgress() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Progress saved successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  void updateStatus() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Status updated successfully',
        ),
      ),
    );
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
                  40,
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
                      'Work Progress',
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
                      'Update job progress',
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
                            'Job Information',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize: 18,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                              16),

                          _buildInfoRow(
                            'Resident',
                            'Sunita Singh',
                          ),

                          const SizedBox(
                              height: 8),

                          _buildInfoRow(
                            'Flat',
                            'A-405',
                          ),

                          const SizedBox(
                              height: 8),

                          _buildInfoRow(
                            'Service',
                            'Plumbing',
                          ),

                          const SizedBox(
                              height: 8),

                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: const [
                              Text(
                                'Status',
                                style:
                                TextStyle(
                                  color: Color(
                                      0xFF6B7280),
                                  fontSize:
                                  14,
                                ),
                              ),
                              Text(
                                'In Progress',
                                style:
                                TextStyle(
                                  color: Color(
                                      0xFF3B82F6),
                                  fontSize:
                                  14,
                                  fontWeight:
                                  FontWeight
                                      .w500,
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
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Upload Progress Photo',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(
                              height:
                              12),

                          InkWell(
                            onTap: () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    'Upload Image Clicked',
                                  ),
                                ),
                              );
                            },
                            child:
                            Container(
                              width:
                              double.infinity,
                              padding:
                              const EdgeInsets.all(
                                  24),
                              decoration:
                              BoxDecoration(
                                border:
                                Border.all(
                                  color: const Color(
                                      0xFFE5E7EB),
                                  width:
                                  2,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                    16),
                              ),
                              child:
                              const Column(
                                children: [
                                  Icon(
                                    Icons
                                        .upload,
                                    size:
                                    40,
                                    color:
                                    Color(
                                        0xFF9CA3AF),
                                  ),
                                  SizedBox(
                                      height:
                                      8),
                                  Text(
                                    'Upload image',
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
                            'Add Notes',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(
                              height:
                              12),

                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              const Padding(
                                padding:
                                EdgeInsets.only(
                                    top:
                                    10),
                                child: Icon(
                                  Icons
                                      .description,
                                  color: Color(
                                      0xFF9CA3AF),
                                ),
                              ),

                              const SizedBox(
                                  width:
                                  8),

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
                                    'Add work progress notes...',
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
                        height: 20),

                    Row(
                      children: [
                        Expanded(
                          child:
                          ElevatedButton.icon(
                            onPressed:
                            saveProgress,
                            icon:
                            const Icon(
                              Icons.save,
                            ),
                            label:
                            const Text(
                              'Save Progress',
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

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child:
                          ElevatedButton.icon(
                            onPressed:
                            updateStatus,
                            icon:
                            const Icon(
                              Icons.refresh,
                            ),
                            label:
                            const Text(
                              'Update Status',
                            ),
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xFF10B981),
                              foregroundColor:
                              Colors.white,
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

  Widget _buildInfoRow(
      String label,
      String value,
      ) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment
          .spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}