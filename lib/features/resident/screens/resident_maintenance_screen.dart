import 'package:flutter/material.dart';

class ResidentMaintenanceScreen extends StatefulWidget {
  const ResidentMaintenanceScreen({super.key});

  @override
  State<ResidentMaintenanceScreen> createState() =>
      _ResidentMaintenanceScreenState();
}

class _ResidentMaintenanceScreenState
    extends State<ResidentMaintenanceScreen> {
  final Map<String, dynamic> currentBill = {
    'month': 'June 2024',
    'amount': '₹2,500',
    'dueDate': 'Jun 20, 2024',
    'status': 'pending',
  };

  final List<Map<String, dynamic>> previousBills = [
    {
      'month': 'May 2024',
      'amount': '₹2,500',
      'status': 'paid',
      'paidDate': 'May 18, 2024',
    },
    {
      'month': 'April 2024',
      'amount': '₹2,500',
      'status': 'paid',
      'paidDate': 'Apr 15, 2024',
    },
    {
      'month': 'March 2024',
      'amount': '₹2,500',
      'status': 'paid',
      'paidDate': 'Mar 12, 2024',
    },
  ];

  void _downloadBill() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading bill...'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  24,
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
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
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
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Maintenance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Track your maintenance payments',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // Current Bill
              Transform.translate(
                offset: const Offset(0, -12),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding:
                    const EdgeInsets.all(
                      24,
                    ),
                    decoration:
                    BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(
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
                          Color.fromRGBO(
                            0,
                            0,
                            0,
                            0.10,
                          ),
                          blurRadius: 10,
                          offset:
                          Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [
                                const Text(
                                  'Current Bill',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                      0xFF1F2937,
                                    ),
                                    fontSize:
                                    20,
                                    fontWeight:
                                    FontWeight
                                        .w600,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    4),
                                Text(
                                  currentBill[
                                  'month'],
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
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                                vertical: 6,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xFFFEF3C7,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                  8,
                                ),
                              ),
                              child:
                              const Text(
                                'Pending',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                    0xFF92400E,
                                  ),
                                  fontSize:
                                  12,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 20),

                        Row(
                          children: [
                            const Icon(
                              Icons
                                  .currency_rupee,
                              color: Color(
                                  0xFF6C5CE7),
                            ),
                            const SizedBox(
                                width: 8),
                            const Text(
                              'Amount',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 8),

                        Text(
                          currentBill[
                          'amount'],
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6C5CE7),
                            fontSize: 32,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        Row(
                          children: [
                            const Icon(
                              Icons
                                  .calendar_month,
                              color: Color(
                                  0xFF6C5CE7),
                            ),
                            const SizedBox(
                                width: 8),
                            const Text(
                              'Due Date',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 8),

                        Align(
                          alignment:
                          Alignment
                              .centerLeft,
                          child: Text(
                            currentBill[
                            'dueDate'],
                            style:
                            const TextStyle(
                              color:
                              Color(
                                0xFF1F2937,
                              ),
                              fontSize:
                              16,
                            ),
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
                                    () {
                                  Navigator.pushNamed(
                                    context,
                                    '/payment-submission',
                                  );
                                },
                                icon:
                                const Icon(
                                  Icons
                                      .upload,
                                  color:
                                  Colors.white,
                                ),
                                label:
                                const Text(
                                  'Pay Now',
                                  style:
                                  TextStyle(
                                    color:
                                    Colors.white,
                                  ),
                                ),
                                style:
                                ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(
                                      0xFF6C5CE7),
                                  elevation:
                                  6,
                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical:
                                    14,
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
                            const SizedBox(
                                width:
                                12),
                            SizedBox(
                              width: 56,
                              height: 56,
                              child:
                              OutlinedButton(
                                onPressed:
                                _downloadBill,
                                style:
                                OutlinedButton.styleFrom(
                                  side:
                                  const BorderSide(
                                    color:
                                    Color(
                                      0xFF6C5CE7,
                                    ),
                                    width:
                                    2,
                                  ),
                                  shape:
                                  RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                child:
                                const Icon(
                                  Icons
                                      .download,
                                  color:
                                  Color(
                                    0xFF6C5CE7,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Previous Bills
              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children: [
                        const Text(
                          'Previous Bills',
                          style:
                          TextStyle(
                            color:
                            Color(
                              0xFF1F2937,
                            ),
                            fontSize:
                            20,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/payment-history',
                            );
                          },
                          child:
                          const Text(
                            'View All',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 12),

                    ...previousBills.map(
                          (bill) =>
                          Container(
                            width:
                            double.infinity,
                            margin:
                            const EdgeInsets.only(
                              bottom: 12,
                            ),
                            padding:
                            const EdgeInsets.all(
                              16,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white,
                              borderRadius:
                              BorderRadius.circular(
                                  12),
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
                              mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                                  children: [
                                    Text(
                                      bill[
                                      'month'],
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
                                      'Paid on ${bill['paidDate']}',
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF6B7280,
                                        ),
                                        fontSize:
                                        13,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .end,
                                  children: [
                                    Text(
                                      bill[
                                      'amount'],
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF1F2937,
                                        ),
                                        fontWeight:
                                        FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(
                                        height:
                                        4),
                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.check_circle,
                                          size:
                                          16,
                                          color:
                                          Color(
                                            0xFF10B981,
                                          ),
                                        ),
                                        SizedBox(
                                            width:
                                            4),
                                        Text(
                                          'Paid',
                                          style:
                                          TextStyle(
                                            color:
                                            Color(
                                              0xFF10B981,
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
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 24),
            ],
          ),
        ),
      ),
    );
  }
}