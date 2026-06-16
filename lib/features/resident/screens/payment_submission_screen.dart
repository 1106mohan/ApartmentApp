import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PaymentSubmissionScreen extends StatefulWidget {
  const PaymentSubmissionScreen({super.key});

  @override
  State<PaymentSubmissionScreen> createState() =>
      _PaymentSubmissionScreenState();
}

class _PaymentSubmissionScreenState
    extends State<PaymentSubmissionScreen> {
  final TextEditingController _transactionIdController =
  TextEditingController();

  DateTime? _paymentDate;
  File? _screenshot;

  bool get _isFormValid {
    return _transactionIdController.text
        .trim()
        .isNotEmpty &&
        _paymentDate != null &&
        _screenshot != null;
  }

  @override
  void initState() {
    super.initState();

    _transactionIdController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _transactionIdController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? pickedDate =
    await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        _paymentDate = pickedDate;
      });
    }
  }

  Future<void> _pickScreenshot() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image =
    await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        _screenshot = File(image.path);
      });
    }
  }

  void _submitPayment() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Payment submitted for verification',
        ),
      ),
    );

    Navigator.pop(context);
  }

  String get _formattedDate {
    if (_paymentDate == null) {
      return 'Select Payment Date';
    }

    return "${_paymentDate!.day.toString().padLeft(2, '0')}/"
        "${_paymentDate!.month.toString().padLeft(2, '0')}/"
        "${_paymentDate!.year}";
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor =
    Color(0xFF6C5CE7);

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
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
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color:
                            Colors.white70,
                            size: 20,
                          ),
                          SizedBox(
                              width: 8),
                          Text(
                            'Back',
                            style:
                            TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                        height: 24),
                    const Text(
                      'Upload Payment',
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                        height: 6),
                    const Text(
                      'Submit payment proof for verification',
                      style: TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 14,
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
                    // Transaction ID
                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Transaction ID *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons
                                    .description_outlined,
                                color:
                                Color(
                                  0xFF9CA3AF,
                                ),
                              ),
                              const SizedBox(
                                  width:
                                  10),
                              Expanded(
                                child:
                                TextField(
                                  controller:
                                  _transactionIdController,
                                  decoration:
                                  const InputDecoration(
                                    hintText:
                                    'Enter transaction ID',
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
                        height: 16),

                    // Payment Date
                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Payment Date *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          InkWell(
                            onTap:
                            _pickDate,
                            child: Row(
                              children: [
                                const Icon(
                                  Icons
                                      .calendar_month,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                ),
                                const SizedBox(
                                    width:
                                    10),
                                Expanded(
                                  child:
                                  Text(
                                    _formattedDate,
                                    style:
                                    const TextStyle(
                                      color:
                                      Color(
                                        0xFF1F2937,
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

                    const SizedBox(
                        height: 16),

                    // Upload Screenshot
                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Upload Screenshot *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 16),
                          Container(
                            width:
                            double.infinity,
                            padding:
                            const EdgeInsets
                                .all(24),
                            decoration:
                            BoxDecoration(
                              border:
                              Border.all(
                                width:
                                2,
                                color:
                                const Color(
                                    0xFFE5E7EB),
                              ),
                              borderRadius:
                              BorderRadius.circular(
                                  12),
                            ),
                            child: _screenshot !=
                                null
                                ? Column(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(
                                      10),
                                  child:
                                  Image.file(
                                    _screenshot!,
                                    fit: BoxFit
                                        .cover,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    12),
                                TextButton(
                                  onPressed:
                                      () {
                                    setState(
                                            () {
                                          _screenshot =
                                          null;
                                        });
                                  },
                                  child:
                                  const Text(
                                    'Change Image',
                                    style:
                                    TextStyle(
                                      color:
                                      primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            )
                                : Column(
                              children: [
                                const Icon(
                                  Icons
                                      .cloud_upload_outlined,
                                  size:
                                  48,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    12),
                                const Text(
                                  'Click to upload payment screenshot',
                                  textAlign:
                                  TextAlign.center,
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                      0xFF6B7280,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    height:
                                    8),
                                TextButton(
                                  onPressed:
                                  _pickScreenshot,
                                  child:
                                  const Text(
                                    'Browse Files',
                                    style:
                                    TextStyle(
                                      color:
                                      primaryColor,
                                    ),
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

                    // Info Card
                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets
                          .all(16),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFFEEF2FF),
                        border:
                        Border.all(
                          color:
                          const Color(
                              0xFFC4B5FD),
                        ),
                        borderRadius:
                        BorderRadius.circular(
                            12),
                      ),
                      child: const Text(
                        'Upload a clear screenshot of your payment transaction',
                        textAlign:
                        TextAlign.center,
                        style:
                        TextStyle(
                          color: Color(
                              0xFF6C5CE7),
                          fontSize: 14,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    // Submit Button
                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child:
                      ElevatedButton(
                        onPressed:
                        _isFormValid
                            ? _submitPayment
                            : null,
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          primaryColor,
                          disabledBackgroundColor:
                          primaryColor
                              .withOpacity(
                              0.5),
                          elevation:
                          8,
                          shadowColor:
                          const Color(
                              0x336C5CE7),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                        child:
                        const Text(
                          'Submit Payment',
                          style:
                          TextStyle(
                            color:
                            Colors.white,
                            fontSize:
                            16,
                            fontWeight:
                            FontWeight
                                .w600,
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

  Widget _buildCard({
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
            12),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(
                0, 0, 0, 0.05),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}