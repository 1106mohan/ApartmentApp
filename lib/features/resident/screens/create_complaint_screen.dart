import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateComplaintScreen extends StatefulWidget {
  const CreateComplaintScreen({super.key});

  @override
  State<CreateComplaintScreen> createState() =>
      _CreateComplaintScreenState();
}

class _CreateComplaintScreenState
    extends State<CreateComplaintScreen> {
  final TextEditingController _titleController =
  TextEditingController();

  final TextEditingController _descriptionController =
  TextEditingController();

  String _priority = 'medium';
  File? _photo;

  bool get _isFormValid {
    return _titleController.text.trim().isNotEmpty &&
        _descriptionController.text.trim().isNotEmpty;
  }

  @override
  void initState() {
    super.initState();

    _titleController.addListener(_refresh);
    _descriptionController.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    _titleController.removeListener(_refresh);
    _descriptionController.removeListener(_refresh);

    _titleController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        _photo = File(image.path);
      });
    }
  }

  void _submitComplaint() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Complaint submitted successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF6C5CE7);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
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
                  colors: [
                    Color(0xFF6C5CE7),
                    Color(0xFF5B4CD4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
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
                    BorderRadius.circular(8),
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
                            color:
                            Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Create Complaint',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Report an issue',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Title *',
                            style: TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          TextField(
                            controller:
                            _titleController,
                            decoration:
                            const InputDecoration(
                              hintText:
                              'Enter complaint title',
                              border:
                              InputBorder
                                  .none,
                              isCollapsed:
                              true,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Description *',
                            style: TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          TextField(
                            controller:
                            _descriptionController,
                            maxLines: 5,
                            decoration:
                            const InputDecoration(
                              hintText:
                              'Describe the issue in detail',
                              border:
                              InputBorder
                                  .none,
                              isCollapsed:
                              true,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Upload Photo (Optional)',
                            style: TextStyle(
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
                                color: const Color(
                                    0xFFE5E7EB),
                                width: 2,
                              ),
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  12),
                            ),
                            child: _photo != null
                                ? Column(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(
                                      12),
                                  child:
                                  Image.file(
                                    _photo!,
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
                                          _photo =
                                          null;
                                        });
                                  },
                                  child:
                                  const Text(
                                    'Change Photo',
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
                                  'Upload a photo of the issue',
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
                                  _pickImage,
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

                    const SizedBox(height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Priority *',
                            style: TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(
                              height: 12),
                          _priorityTile(
                            value: 'low',
                            label: 'Low',
                            color:
                            const Color(
                                0xFF10B981),
                          ),
                          const SizedBox(
                              height: 8),
                          _priorityTile(
                            value: 'medium',
                            label: 'Medium',
                            color:
                            const Color(
                                0xFFF59E0B),
                          ),
                          const SizedBox(
                              height: 8),
                          _priorityTile(
                            value: 'high',
                            label: 'High',
                            color:
                            const Color(
                                0xFFEF4444),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width:
                      double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed:
                        _isFormValid
                            ? _submitComplaint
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
                          elevation: 10,
                          shadowColor:
                          primaryColor
                              .withOpacity(
                              0.2),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                12),
                          ),
                        ),
                        child:
                        const Text(
                          'Submit Complaint',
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

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priorityTile({
    required String value,
    required String label,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _priority = value;
        });
      },
      borderRadius:
      BorderRadius.circular(10),
      child: Container(
        padding:
        const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:
          const Color(0xFFF8F9FD),
          borderRadius:
          BorderRadius.circular(
              10),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: _priority,
              activeColor:
              const Color(
                  0xFF6C5CE7),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _priority = val;
                  });
                }
              },
            ),
            Expanded(
              child: Text(
                label,
                style:
                const TextStyle(
                  color: Color(
                      0xFF1F2937),
                ),
              ),
            ),
            Container(
              width: 12,
              height: 12,
              decoration:
              BoxDecoration(
                color: color,
                shape:
                BoxShape.circle,
              ),
            ),
          ],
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
          color: const Color(
              0xFFE5E7EB),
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