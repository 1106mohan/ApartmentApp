import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreatePrivateEventScreen extends StatefulWidget {
  const CreatePrivateEventScreen({super.key});

  @override
  State<CreatePrivateEventScreen> createState() =>
      _CreatePrivateEventScreenState();
}

class _CreatePrivateEventScreenState
    extends State<CreatePrivateEventScreen> {
  final TextEditingController _eventNameController =
  TextEditingController();

  final TextEditingController _venueController =
  TextEditingController();

  final TextEditingController _descriptionController =
  TextEditingController();

  final TextEditingController _maxGuestsController =
  TextEditingController();

  String _eventType = 'birthday';

  DateTime? _eventDate;
  TimeOfDay? _eventTime;

  File? _banner;

  final List<Map<String, String>> _eventTypes = [
    {
      'value': 'birthday',
      'label': 'Birthday Party',
    },
    {
      'value': 'housewarming',
      'label': 'House Warming',
    },
    {
      'value': 'festival',
      'label': 'Festival Celebration',
    },
    {
      'value': 'meeting',
      'label': 'Meeting',
    },
    {
      'value': 'other',
      'label': 'Other',
    },
  ];

  bool get _isFormValid {
    return _eventNameController.text.trim().isNotEmpty &&
        _eventDate != null &&
        _eventTime != null &&
        _venueController.text.trim().isNotEmpty;
  }

  @override
  void initState() {
    super.initState();

    _eventNameController.addListener(_refresh);
    _venueController.addListener(_refresh);
    _descriptionController.addListener(_refresh);
    _maxGuestsController.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    _eventNameController.dispose();
    _venueController.dispose();
    _descriptionController.dispose();
    _maxGuestsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? selectedDate =
    await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      setState(() {
        _eventDate = selectedDate;
      });
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? selectedTime =
    await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime != null) {
      setState(() {
        _eventTime = selectedTime;
      });
    }
  }

  Future<void> _pickBanner() async {
    final ImagePicker picker = ImagePicker();

    final XFile? image =
    await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        _banner = File(image.path);
      });
    }
  }

  void _saveDraft() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Draft saved successfully',
        ),
      ),
    );
  }

  void _handleNext() {
    final Map<String, dynamic> eventData = {
      'eventName':
      _eventNameController.text.trim(),
      'eventType': _eventType,
      'eventDate': _eventDate,
      'eventTime': _eventTime,
      'venue':
      _venueController.text.trim(),
      'description':
      _descriptionController.text.trim(),
      'maxGuests':
      _maxGuestsController.text.trim(),
      'banner': _banner?.path,
    };

    Navigator.pushNamed(
      context,
      '/select-invitees',
      arguments: eventData,
    );
  }

  String get _formattedDate {
    if (_eventDate == null) {
      return 'Select Date';
    }

    return "${_eventDate!.day.toString().padLeft(2, '0')}/"
        "${_eventDate!.month.toString().padLeft(2, '0')}/"
        "${_eventDate!.year}";
  }

  String get _formattedTime {
    if (_eventTime == null) {
      return 'Select Time';
    }

    return _eventTime!.format(context);
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor =
    Color(0xFF6C5CE7);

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
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6C5CE7),
                    Color(0xFF5B4CD4),
                  ],
                  begin:
                  Alignment.topLeft,
                  end: Alignment
                      .bottomRight,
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
                          color: Colors
                              .white70,
                          size: 20,
                        ),
                        SizedBox(
                            width: 8),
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
                  const SizedBox(
                      height: 24),
                  const Text(
                    'Create Event',
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 28,
                      fontWeight:
                      FontWeight
                          .w700,
                    ),
                  ),
                  const SizedBox(
                      height: 6),
                  const Text(
                    'Plan your private event',
                    style: TextStyle(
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
                const EdgeInsets.all(
                    24),
                child: Column(
                  children: [
                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Event Name *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          TextField(
                            controller:
                            _eventNameController,
                            decoration:
                            const InputDecoration(
                              hintText:
                              'e.g., My Birthday Celebration',
                              border:
                              InputBorder
                                  .none,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Event Type *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 12),
                          ..._eventTypes.map(
                                (type) =>
                                Padding(
                                  padding:
                                  const EdgeInsets.only(
                                      bottom:
                                      8),
                                  child:
                                  Container(
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      const Color(
                                          0xFFF8F9FD),
                                      borderRadius:
                                      BorderRadius.circular(
                                          10),
                                    ),
                                    child:
                                    RadioListTile<
                                        String>(
                                      value: type[
                                      'value']!,
                                      groupValue:
                                      _eventType,
                                      activeColor:
                                      primaryColor,
                                      title: Text(
                                        type[
                                        'label']!,
                                      ),
                                      onChanged:
                                          (
                                          value,
                                          ) {
                                        setState(
                                                () {
                                              _eventType =
                                              value!;
                                            });
                                      },
                                    ),
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    _buildDateTimeCard(
                      title:
                      'Event Date *',
                      icon:
                      Icons.calendar_month,
                      value:
                      _formattedDate,
                      onTap:
                      _pickDate,
                    ),

                    const SizedBox(
                        height: 16),

                    _buildDateTimeCard(
                      title:
                      'Event Time *',
                      icon:
                      Icons.access_time,
                      value:
                      _formattedTime,
                      onTap:
                      _pickTime,
                    ),

                    const SizedBox(
                        height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Venue *',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons
                                    .location_on_outlined,
                                color: Color(
                                    0xFF9CA3AF),
                              ),
                              const SizedBox(
                                  width:
                                  8),
                              Expanded(
                                child:
                                TextField(
                                  controller:
                                  _venueController,
                                  decoration:
                                  const InputDecoration(
                                    hintText:
                                    'e.g., Community Hall, Flat A101',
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

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Description',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          TextField(
                            controller:
                            _descriptionController,
                            maxLines:
                            4,
                            decoration:
                            const InputDecoration(
                              hintText:
                              'Event details and instructions',
                              border:
                              InputBorder
                                  .none,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Maximum Guests',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 8),
                          TextField(
                            controller:
                            _maxGuestsController,
                            keyboardType:
                            TextInputType
                                .number,
                            decoration:
                            const InputDecoration(
                              hintText:
                              'e.g., 50',
                              border:
                              InputBorder
                                  .none,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    _buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Event Banner (Optional)',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6B7280),
                            ),
                          ),
                          const SizedBox(
                              height: 12),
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
                            child: _banner !=
                                null
                                ? Column(
                              children: [
                                ClipRRect(
                                  borderRadius:
                                  BorderRadius.circular(
                                      10),
                                  child:
                                  Image.file(
                                    _banner!,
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
                                          _banner =
                                          null;
                                        });
                                  },
                                  child:
                                  const Text(
                                    'Change Banner',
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
                                  'Upload event banner',
                                  style:
                                  TextStyle(
                                    color:
                                    Color(
                                      0xFF6B7280,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed:
                                  _pickBanner,
                                  child:
                                  const Text(
                                    'Browse Files',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    Row(
                      children: [
                        Expanded(
                          child:
                          OutlinedButton(
                            onPressed:
                            _saveDraft,
                            style:
                            OutlinedButton.styleFrom(
                              padding:
                              const EdgeInsets.symmetric(
                                  vertical:
                                  16),
                              side:
                              const BorderSide(
                                color: Color(
                                    0xFFE5E7EB),
                                width:
                                2,
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    12),
                              ),
                            ),
                            child:
                            const Text(
                              'Save Draft',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFF6B7280),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                            width: 12),
                        Expanded(
                          child:
                          ElevatedButton(
                            onPressed:
                            _isFormValid
                                ? _handleNext
                                : null,
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              primaryColor,
                              disabledBackgroundColor:
                              primaryColor
                                  .withOpacity(
                                  0.5),
                              elevation:
                              8,
                              shadowColor:
                              primaryColor
                                  .withOpacity(
                                  0.2),
                              padding:
                              const EdgeInsets.symmetric(
                                  vertical:
                                  16),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    12),
                              ),
                            ),
                            child:
                            const Text(
                              'Next',
                              style:
                              TextStyle(
                                color: Colors
                                    .white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeCard({
    required String title,
    required IconData icon,
    required String value,
    required VoidCallback onTap,
  }) {
    return _buildCard(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: onTap,
            child: Row(
              children: [
                Icon(
                  icon,
                  color:
                  const Color(
                      0xFF9CA3AF),
                ),
                const SizedBox(
                    width: 8),
                Expanded(
                  child: Text(
                    value,
                    style:
                    const TextStyle(
                      color: Color(
                          0xFF1F2937),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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