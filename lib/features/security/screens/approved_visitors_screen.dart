import 'package:flutter/material.dart';

class ApprovedVisitorModel {
  final int id;
  final String name;
  final String flat;
  final String approvalTime;
  final String approvedBy;

  const ApprovedVisitorModel({
    required this.id,
    required this.name,
    required this.flat,
    required this.approvalTime,
    required this.approvedBy,
  });
}

class ApprovedVisitorsScreen extends StatefulWidget {
  const ApprovedVisitorsScreen({super.key});

  @override
  State<ApprovedVisitorsScreen> createState() =>
      _ApprovedVisitorsScreenState();
}

class _ApprovedVisitorsScreenState
    extends State<ApprovedVisitorsScreen> {
  final List<ApprovedVisitorModel> visitors = const [
    ApprovedVisitorModel(
      id: 1,
      name: 'Rajesh Kumar',
      flat: 'A101',
      approvalTime: '10:30 AM',
      approvedBy: 'Mohan Kumar',
    ),
    ApprovedVisitorModel(
      id: 2,
      name: 'Priya Sharma',
      flat: 'B205',
      approvalTime: '11:15 AM',
      approvedBy: 'Ramesh Singh',
    ),
    ApprovedVisitorModel(
      id: 3,
      name: 'Amit Patel',
      flat: 'C102',
      approvalTime: '12:00 PM',
      approvedBy: 'Sanjay Reddy',
    ),
  ];

  void _allowEntry(ApprovedVisitorModel visitor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Allow Entry'),
        content: Text(
          'Allow entry for ${visitor.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
            ),
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${visitor.name} entry approved',
                  ),
                ),
              );

              Navigator.pushNamed(
                context,
                '/entry-confirmation',
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _rejectVisitor(ApprovedVisitorModel visitor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Visitor'),
        content: Text(
          'Reject ${visitor.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
            ),
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${visitor.name} rejected',
                  ),
                ),
              );
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                24,
                16,
                24,
                24,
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
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            color: Colors.white70,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Back',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Approved Visitors',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ready for entry',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: visitors.length,
                itemBuilder: (context, index) {
                  final visitor = visitors[index];

                  return Container(
                    margin:
                    const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                      border: Border.all(
                        color:
                        const Color(0xFFE5E7EB),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A000000),
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                        0xFFD1FAE5,
                                      ),
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                        12,
                                      ),
                                    ),
                                    child:
                                    const Icon(
                                      Icons
                                          .check_circle,
                                      color:
                                      Color(
                                        0xFF10B981,
                                      ),
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                      width: 12),
                                  Expanded(
                                    child:
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                      children: [
                                        Text(
                                          visitor
                                              .name,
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
                                        const SizedBox(
                                            height:
                                            4),
                                        Text(
                                          visitor
                                              .flat,
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                              0xFF6B7280,
                                            ),
                                            fontSize:
                                            14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xFFD1FAE5,
                                ),
                                borderRadius:
                                BorderRadius
                                    .circular(
                                  8,
                                ),
                              ),
                              child: const Text(
                                'Approved',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                    0xFF065F46,
                                  ),
                                  fontSize:
                                  12,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Text(
                              'Approval Time: ${visitor.approvalTime}',
                              style:
                              const TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(
                                height: 4),
                            Text(
                              'Approved By: ${visitor.approvedBy}',
                              style:
                              const TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child:
                              ElevatedButton.icon(
                                onPressed: () {
                                  _allowEntry(
                                    visitor,
                                  );
                                },
                                icon:
                                const Icon(
                                  Icons.login,
                                  size: 18,
                                ),
                                label:
                                const Text(
                                  'Allow Entry',
                                ),
                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(
                                    0xFF10B981,
                                  ),
                                  foregroundColor:
                                  Colors
                                      .white,
                                  elevation:
                                  0,
                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical:
                                    12,
                                  ),
                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(
                                      8,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xFFFEE2E2,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                  8,
                                ),
                              ),
                              child:
                              IconButton(
                                onPressed: () {
                                  _rejectVisitor(
                                    visitor,
                                  );
                                },
                                icon:
                                const Icon(
                                  Icons
                                      .cancel,
                                  color:
                                  Color(
                                    0xFFEF4444,
                                  ),
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}