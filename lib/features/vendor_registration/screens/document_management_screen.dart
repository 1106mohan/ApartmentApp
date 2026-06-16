import 'package:flutter/material.dart';

class DocumentManagementScreen extends StatefulWidget {
  const DocumentManagementScreen({super.key});

  @override
  State<DocumentManagementScreen> createState() =>
      _DocumentManagementScreenState();
}

class _DocumentManagementScreenState
    extends State<DocumentManagementScreen> {
  final List<Map<String, dynamic>> documents = [
    {
      "name": "ID Proof",
      "status": "Verified",
      "uploaded": true,
      "color": const Color(0xFF10B981),
    },
    {
      "name": "Business License",
      "status": "Verified",
      "uploaded": true,
      "color": const Color(0xFF10B981),
    },
    {
      "name": "Service Certification",
      "status": "Pending",
      "uploaded": true,
      "color": const Color(0xFFF59E0B),
    },
    {
      "name": "Insurance",
      "status": "Not Uploaded",
      "uploaded": false,
      "color": const Color(0xFFEF4444),
    },
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  IconData getStatusIcon(
      String status) {
    switch (status) {
      case 'Verified':
        return Icons.check_circle;
      case 'Pending':
        return Icons.warning_amber_rounded;
      default:
        return Icons.error_outline;
    }
  }

  Widget buildDocumentCard(
      Map<String, dynamic> doc) {
    final Color color = doc['color'];

    return Container(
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
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration:
                BoxDecoration(
                  color:
                  color.withOpacity(
                    0.15,
                  ),
                  borderRadius:
                  BorderRadius
                      .circular(
                      12),
                ),
                child: Icon(
                  Icons.description,
                  color: color,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Text(
                      doc['name'],
                      style:
                      const TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight
                            .w600,
                        color: Color(
                            0xFF1F2937),
                      ),
                    ),

                    const SizedBox(
                        height: 6),

                    Row(
                      children: [
                        Icon(
                          getStatusIcon(
                            doc['status'],
                          ),
                          color: color,
                          size: 18,
                        ),

                        const SizedBox(
                            width: 6),

                        Text(
                          doc['status'],
                          style:
                          TextStyle(
                            color:
                            color,
                            fontSize:
                            12,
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
            ],
          ),

          const SizedBox(height: 16),

          if (doc['uploaded'])
            Row(
              children: [
                Expanded(
                  child:
                  ElevatedButton.icon(
                    onPressed:
                        () {
                      showMessage(
                        'View document',
                      );
                    },
                    icon:
                    const Icon(
                      Icons
                          .visibility,
                      size: 18,
                    ),
                    label:
                    const Text(
                      'View',
                    ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                          0xFFEEF2FF),
                      foregroundColor:
                      const Color(
                          0xFF6C5CE7),
                      elevation:
                      0,
                    ),
                  ),
                ),

                const SizedBox(
                    width: 8),

                Expanded(
                  child:
                  ElevatedButton.icon(
                    onPressed:
                        () {
                      showMessage(
                        'Replace document',
                      );
                    },
                    icon:
                    const Icon(
                      Icons.refresh,
                      size: 18,
                    ),
                    label:
                    const Text(
                      'Replace',
                    ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                          0xFFFEF3C7),
                      foregroundColor:
                      const Color(
                          0xFFF59E0B),
                      elevation:
                      0,
                    ),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child:
              ElevatedButton.icon(
                onPressed:
                    () {
                  showMessage(
                    'Upload document',
                  );
                },
                icon:
                const Icon(
                  Icons.upload,
                  size: 18,
                ),
                label:
                const Text(
                  'Upload',
                ),
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                      0xFF6C5CE7),
                  foregroundColor:
                  Colors.white,
                ),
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
                      'Vendor Documents',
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
                      'Manage your documents',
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
                  children:
                  documents
                      .map(
                        (doc) =>
                        Padding(
                          padding:
                          const EdgeInsets.only(
                            bottom:
                            12,
                          ),
                          child:
                          buildDocumentCard(
                            doc,
                          ),
                        ),
                  )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}