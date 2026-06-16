import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class NewVisitorEntryScreen extends StatefulWidget {
  const NewVisitorEntryScreen({super.key});

  @override
  State<NewVisitorEntryScreen> createState() =>
      _NewVisitorEntryScreenState();
}

class _NewVisitorEntryScreenState
    extends State<NewVisitorEntryScreen> {
  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController visitorNameController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  final TextEditingController remarksController =
  TextEditingController();

  String purpose = 'guest';
  String block = '';
  String flat = '';

  File? photo;

  final ImagePicker _picker = ImagePicker();

  final List<Map<String, String>> purposes = [
    {'value': 'guest', 'label': 'Guest'},
    {'value': 'delivery', 'label': 'Delivery'},
    {'value': 'courier', 'label': 'Courier'},
    {'value': 'food', 'label': 'Food Delivery'},
    {'value': 'cab', 'label': 'Cab Driver'},
    {'value': 'maintenance', 'label': 'Maintenance Staff'},
    {'value': 'housekeeping', 'label': 'Housekeeping'},
    {'value': 'other', 'label': 'Other'},
  ];

  final Map<String, List<String>> blockFlats = {
    'A': [
      '101',
      '102',
      '103',
      '104',
      '201',
      '202',
      '203',
      '204',
      '301',
      '302',
      '303',
      '304',
    ],
    'B': [
      '101',
      '102',
      '103',
      '104',
      '105',
      '201',
      '202',
      '203',
      '204',
      '205',
      '301',
      '302',
      '303',
      '304',
      '305',
    ],
    'C': [
      '101',
      '102',
      '103',
      '201',
      '202',
      '203',
      '301',
      '302',
      '303',
    ],
    'D': [
      '101',
      '102',
      '103',
      '104',
      '105',
      '106',
      '201',
      '202',
      '203',
      '204',
      '205',
      '206',
    ],
  };

  List<String> get availableFlats =>
      block.isNotEmpty
          ? blockFlats[block] ?? []
          : [];

  @override
  void dispose() {
    visitorNameController.dispose();
    mobileController.dispose();
    remarksController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        photo = File(image.path);
      });
    }
  }

  void _removePhoto() {
    setState(() {
      photo = null;
    });
  }

  void _handleBlockChange(
      String? selectedBlock,
      ) {
    if (selectedBlock == null) {
      return;
    }

    setState(() {
      block = selectedBlock;
      flat = '';
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (block.isEmpty || flat.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill all required fields',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Approval Request Sent To Resident',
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

  Widget _buildCard({
    required Widget child,
  }) {
    return Container(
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
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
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
                              Icons.arrow_back,
                              color:
                              Colors.white70,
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
                      'Visitor Entry',
                      style:
                      TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      'Add new visitor details',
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
                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Visitor Photo',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Center(
                              child: photo !=
                                  null
                                  ? Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius:
                                    BorderRadius.circular(
                                      12,
                                    ),
                                    child:
                                    Image.file(
                                      photo!,
                                      width:
                                      128,
                                      height:
                                      128,
                                      fit: BoxFit
                                          .cover,
                                    ),
                                  ),
                                  Positioned(
                                    top:
                                    8,
                                    right:
                                    8,
                                    child:
                                    InkWell(
                                      onTap:
                                      _removePhoto,
                                      child:
                                      Container(
                                        padding:
                                        const EdgeInsets.all(
                                          6,
                                        ),
                                        decoration:
                                        const BoxDecoration(
                                          color:
                                          Colors.white,
                                          shape:
                                          BoxShape.circle,
                                        ),
                                        child:
                                        const Icon(
                                          Icons.camera_alt,
                                          size:
                                          16,
                                          color:
                                          Color(0xFF6C5CE7),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                                  : InkWell(
                                onTap:
                                _pickPhoto,
                                child:
                                Container(
                                  width:
                                  128,
                                  height:
                                  128,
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
                                  const Column(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.camera_alt_outlined,
                                        size:
                                        32,
                                        color:
                                        Color(0xFF9CA3AF),
                                      ),
                                      SizedBox(
                                        height:
                                        8,
                                      ),
                                      Text(
                                        'Take Photo',
                                        style:
                                        TextStyle(
                                          color:
                                          Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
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
                              'Visitor Name *',
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.person,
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
                                    visitorNameController,
                                    decoration:
                                    const InputDecoration(
                                      border:
                                      InputBorder.none,
                                      hintText:
                                      'Enter visitor name',
                                    ),
                                    validator:
                                        (
                                        value,
                                        ) {
                                      if (value ==
                                          null ||
                                          value
                                              .trim()
                                              .isEmpty) {
                                        return 'Visitor name is required';
                                      }
                                      return null;
                                    },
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
                              'Mobile Number *',
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.phone,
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
                                    mobileController,
                                    keyboardType:
                                    TextInputType.phone,
                                    decoration:
                                    const InputDecoration(
                                      border:
                                      InputBorder.none,
                                      hintText:
                                      'Enter mobile number',
                                    ),
                                    validator:
                                        (
                                        value,
                                        ) {
                                      if (value ==
                                          null ||
                                          value
                                              .trim()
                                              .isEmpty) {
                                        return 'Mobile number is required';
                                      }
                                      return null;
                                    },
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
                              'Purpose *',
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            DropdownButtonFormField<
                                String>(
                              value: purpose,
                              decoration:
                              const InputDecoration(
                                filled:
                                true,
                                fillColor:
                                Color(
                                  0xFFF8F9FD,
                                ),
                                border:
                                OutlineInputBorder(),
                              ),
                              items:
                              purposes.map(
                                    (item) {
                                  return DropdownMenuItem<
                                      String>(
                                    value:
                                    item[
                                    'value'],
                                    child:
                                    Text(
                                      item[
                                      'label'] ??
                                          '',
                                    ),
                                  );
                                },
                              ).toList(),
                              onChanged:
                                  (
                                  value,
                                  ) {
                                setState(
                                      () {
                                    purpose =
                                    value!;
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child:
                            _buildCard(
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Select Block *',
                                  ),
                                  const SizedBox(
                                    height:
                                    12,
                                  ),
                                  DropdownButtonFormField<
                                      String>(
                                    value: block
                                        .isEmpty
                                        ? null
                                        : block,
                                    decoration:
                                    const InputDecoration(
                                      filled:
                                      true,
                                      fillColor:
                                      Color(0xFFF8F9FD),
                                      border:
                                      OutlineInputBorder(),
                                    ),
                                    items: const [
                                      DropdownMenuItem(
                                        value:
                                        'A',
                                        child:
                                        Text(
                                          'Block A',
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value:
                                        'B',
                                        child:
                                        Text(
                                          'Block B',
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value:
                                        'C',
                                        child:
                                        Text(
                                          'Block C',
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value:
                                        'D',
                                        child:
                                        Text(
                                          'Block D',
                                        ),
                                      ),
                                    ],
                                    onChanged:
                                    _handleBlockChange,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                            child:
                            _buildCard(
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Select Flat *',
                                  ),
                                  const SizedBox(
                                    height:
                                    12,
                                  ),
                                  DropdownButtonFormField<
                                      String>(
                                    value: flat
                                        .isEmpty
                                        ? null
                                        : flat,
                                    decoration:
                                    const InputDecoration(
                                      filled:
                                      true,
                                      fillColor:
                                      Color(0xFFF8F9FD),
                                      border:
                                      OutlineInputBorder(),
                                    ),
                                    items:
                                    availableFlats
                                        .map(
                                          (
                                          flatNo,
                                          ) {
                                        return DropdownMenuItem<
                                            String>(
                                          value:
                                          flatNo,
                                          child:
                                          Text(
                                            flatNo,
                                          ),
                                        );
                                      },
                                    ).toList(),
                                    onChanged:
                                    block.isEmpty
                                        ? null
                                        : (
                                        value,
                                        ) {
                                      setState(
                                            () {
                                          flat =
                                              value ??
                                                  '';
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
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
                              'Remarks',
                            ),
                            const SizedBox(
                              height: 8,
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
                                        .description_outlined,
                                    color:
                                    Color(
                                      0xFF9CA3AF,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child:
                                  TextFormField(
                                    controller:
                                    remarksController,
                                    maxLines:
                                    3,
                                    decoration:
                                    const InputDecoration(
                                      border:
                                      InputBorder.none,
                                      hintText:
                                      'Additional notes',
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

                      Row(
                        children: [
                          Expanded(
                            child:
                            OutlinedButton(
                              onPressed:
                                  () {
                                Navigator.pop(
                                  context,
                                );
                              },
                              style:
                              OutlinedButton.styleFrom(
                                side:
                                const BorderSide(
                                  color:
                                  Color(
                                    0xFFE5E7EB,
                                  ),
                                  width:
                                  2,
                                ),
                                padding:
                                const EdgeInsets.symmetric(
                                  vertical:
                                  16,
                                ),
                              ),
                              child:
                              const Text(
                                'Cancel',
                                style:
                                TextStyle(
                                  color:
                                  Color(
                                    0xFF6B7280,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                            child:
                            ElevatedButton(
                              onPressed:
                              _submit,
                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                const Color(
                                  0xFF6C5CE7,
                                ),
                                foregroundColor:
                                Colors.white,
                                padding:
                                const EdgeInsets.symmetric(
                                  vertical:
                                  16,
                                ),
                              ),
                              child:
                              const Text(
                                'Submit',
                              ),
                            ),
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
      ),
    );
  }
}