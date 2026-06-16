import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class IncidentReportingScreen extends StatefulWidget {
  const IncidentReportingScreen({super.key});

  @override
  State<IncidentReportingScreen> createState() =>
      _IncidentReportingScreenState();
}

class _IncidentReportingScreenState
    extends State<IncidentReportingScreen> {
  final TextEditingController incidentTypeController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final TextEditingController locationController =
  TextEditingController();

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  String priority = 'medium';

  File? selectedImage;

  final ImagePicker _picker = ImagePicker();

  final List<Map<String, dynamic>> priorities = [
    {
      'value': 'low',
      'label': 'Low',
      'color': Color(0xFF10B981),
    },
    {
      'value': 'medium',
      'label': 'Medium',
      'color': Color(0xFFF59E0B),
    },
    {
      'value': 'high',
      'label': 'High',
      'color': Color(0xFFEF4444),
    },
    {
      'value': 'emergency',
      'label': 'Emergency',
      'color': Color(0xFFDC2626),
    },
  ];

  @override
  void dispose() {
    incidentTypeController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void _submitReport() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Incident report submitted',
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

  InputDecoration _inputDecoration(
      String hint,
      ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF9CA3AF),
      ),
      filled: true,
      fillColor: const Color(0xFFF8F9FD),
      border: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: Color(0xFFE5E7EB),
        ),
      ),
      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(8),
        borderSide:
        const BorderSide(
          color: Color(0xFFE5E7EB),
        ),
      ),
      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(8),
        borderSide:
        const BorderSide(
          color: Color(0xFF6C5CE7),
        ),
      ),
      errorBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(8),
        borderSide:
        const BorderSide(
          color: Colors.red,
        ),
      ),
    );
  }

  Widget _buildCard({
    required Widget child,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
          12,
        ),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: const [
          BoxShadow(
            color:
            Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                width:
                double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
                  24,
                  16,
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
                        EdgeInsets
                            .symmetric(
                          vertical:
                          8,
                        ),
                        child: Row(
                          mainAxisSize:
                          MainAxisSize
                              .min,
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
                                fontSize:
                                16,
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
                      'Report Incident',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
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
                      'Document security incidents',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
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
                  const EdgeInsets
                      .all(24),
                  child: Column(
                    children: [
                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Incident Type *',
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
                              height: 8,
                            ),
                            TextFormField(
                              controller:
                              incidentTypeController,
                              validator:
                                  (
                                  value,
                                  ) {
                                if (value ==
                                    null ||
                                    value
                                        .trim()
                                        .isEmpty) {
                                  return 'Incident Type is required';
                                }
                                return null;
                              },
                              decoration:
                              _inputDecoration(
                                'e.g., Suspicious activity',
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Description *',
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
                              height: 8,
                            ),
                            TextFormField(
                              controller:
                              descriptionController,
                              maxLines: 4,
                              validator:
                                  (
                                  value,
                                  ) {
                                if (value ==
                                    null ||
                                    value
                                        .trim()
                                        .isEmpty) {
                                  return 'Description is required';
                                }
                                return null;
                              },
                              decoration:
                              _inputDecoration(
                                'Describe the incident',
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Location *',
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
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons
                                      .location_on_outlined,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child:
                                  TextFormField(
                                    controller:
                                    locationController,
                                    validator:
                                        (
                                        value,
                                        ) {
                                      if (value ==
                                          null ||
                                          value
                                              .trim()
                                              .isEmpty) {
                                        return 'Location is required';
                                      }
                                      return null;
                                    },
                                    decoration:
                                    const InputDecoration(
                                      hintText:
                                      'e.g., Parking Area',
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
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Upload Photo',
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
                            InkWell(
                              onTap:
                              _pickImage,
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                              child:
                              Container(
                                width: double
                                    .infinity,
                                padding:
                                const EdgeInsets.all(
                                  24,
                                ),
                                decoration:
                                BoxDecoration(
                                  border:
                                  Border.all(
                                    color:
                                    const Color(
                                      0xFFE5E7EB,
                                    ),
                                    width:
                                    2,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(
                                    12,
                                  ),
                                ),
                                child:
                                Column(
                                  children: [
                                    const Icon(
                                      Icons
                                          .upload,
                                      size:
                                      32,
                                      color:
                                      Color(
                                        0xFF9CA3AF,
                                      ),
                                    ),
                                    const SizedBox(
                                      height:
                                      8,
                                    ),
                                    Text(
                                      selectedImage ==
                                          null
                                          ? 'Upload image'
                                          : 'Image Selected',
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF6B7280,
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
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Priority *',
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
                            ...priorities.map(
                                  (
                                  item,
                                  ) {
                                return Container(
                                  margin:
                                  const EdgeInsets.only(
                                    bottom:
                                    8,
                                  ),
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                      0xFFF8F9FD,
                                    ),
                                    borderRadius:
                                    BorderRadius.circular(
                                      8,
                                    ),
                                  ),
                                  child:
                                  RadioListTile<
                                      String>(
                                    value:
                                    item['value'],
                                    groupValue:
                                    priority,
                                    activeColor:
                                    const Color(
                                      0xFF6C5CE7,
                                    ),
                                    onChanged:
                                        (
                                        value,
                                        ) {
                                      setState(
                                            () {
                                          priority =
                                          value!;
                                        },
                                      );
                                    },
                                    title:
                                    Text(
                                      item[
                                      'label'],
                                      style:
                                      const TextStyle(
                                        color:
                                        Color(
                                          0xFF1F2937,
                                        ),
                                      ),
                                    ),
                                    secondary:
                                    Container(
                                      width:
                                      12,
                                      height:
                                      12,
                                      decoration:
                                      BoxDecoration(
                                        color:
                                        item['color'],
                                        shape:
                                        BoxShape.circle,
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
                        height: 20,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton(
                          onPressed:
                          _submitReport,
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(
                              0xFF6C5CE7,
                            ),
                            foregroundColor:
                            Colors.white,
                            elevation:
                            8,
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
                          child:
                          const Text(
                            'Submit Report',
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