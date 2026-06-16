import 'package:flutter/material.dart';

class SupportTicketScreen extends StatefulWidget {
  const SupportTicketScreen({super.key});

  @override
  State<SupportTicketScreen> createState() =>
      _SupportTicketScreenState();
}

class _SupportTicketScreenState
    extends State<SupportTicketScreen> {
  final TextEditingController subjectController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  String selectedCategory = '';
  String selectedPriority = 'medium';

  final List<String> attachments = [];

  final List<String> categories = [
    'Technical Issue',
    'Account Problem',
    'Payment Issue',
    'Feature Request',
    'General Inquiry',
    'Other',
  ];

  @override
  void dispose() {
    subjectController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void addAttachment() {
    setState(() {
      attachments.add(
        'screenshot_${attachments.length + 1}.png',
      );
    });
  }

  void removeAttachment(int index) {
    setState(() {
      attachments.removeAt(index);
    });
  }

  void submitTicket() {
    if (subjectController.text.trim().isEmpty ||
        selectedCategory.isEmpty ||
        descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
          Text('Please fill all required fields'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Support ticket submitted successfully. We'll get back to you soon!",
        ),
      ),
    );

    Navigator.pop(context);
  }

  Color getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return const Color(0xFFEF4444);
      case 'medium':
        return const Color(0xFFF59E0B);
      case 'low':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFFF8F9FD);
    }
  }

  Widget buildPriorityButton(String priority) {
    final bool isSelected =
        selectedPriority == priority;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedPriority = priority;
          });
        },
        borderRadius:
        BorderRadius.circular(10),
        child: Container(
          padding:
          const EdgeInsets.symmetric(
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? getPriorityColor(priority)
                : const Color(0xFFF8F9FD),
            borderRadius:
            BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              priority[0].toUpperCase() +
                  priority.substring(1),
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : const Color(0xFF6B7280),
                fontSize: 13,
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInputCard({
    required Widget child,
  }) {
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
            Colors.black.withOpacity(0.05),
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
            bottom: 40,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  12,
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
                  CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color:
                        Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Raise a Ticket',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "We'll help you resolve this",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(24),
                child: Column(
                  children: [
                    buildInputCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Subject *',
                            style: TextStyle(
                              color:
                              Color(0xFF6B7280),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller:
                            subjectController,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Brief description of the issue',
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildInputCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Category *',
                            style: TextStyle(
                              color:
                              Color(0xFF6B7280),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value:
                            selectedCategory.isEmpty
                                ? null
                                : selectedCategory,
                            decoration:
                            InputDecoration(
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                            ),
                            hint: const Text(
                              'Select a category',
                            ),
                            items: categories
                                .map(
                                  (category) =>
                                  DropdownMenuItem(
                                    value:
                                    category,
                                    child: Text(
                                        category),
                                  ),
                            )
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedCategory =
                                    value ?? '';
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildInputCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Priority',
                            style: TextStyle(
                              color:
                              Color(0xFF6B7280),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              buildPriorityButton(
                                  'low'),
                              const SizedBox(width: 8),
                              buildPriorityButton(
                                  'medium'),
                              const SizedBox(width: 8),
                              buildPriorityButton(
                                  'high'),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildInputCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Description *',
                            style: TextStyle(
                              color:
                              Color(0xFF6B7280),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller:
                            descriptionController,
                            maxLines: 6,
                            decoration:
                            InputDecoration(
                              hintText:
                              'Please describe your issue in detail...',
                              border:
                              OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildInputCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Attachments (Optional)',
                            style: TextStyle(
                              color:
                              Color(0xFF6B7280),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),

                          OutlinedButton.icon(
                            onPressed:
                            addAttachment,
                            icon: const Icon(
                              Icons.upload_file,
                            ),
                            label: const Text(
                              'Upload Screenshot or File',
                            ),
                            style:
                            OutlinedButton.styleFrom(
                              minimumSize:
                              const Size(
                                double.infinity,
                                50,
                              ),
                            ),
                          ),

                          if (attachments.isNotEmpty)
                            const SizedBox(
                                height: 12),

                          ...attachments
                              .asMap()
                              .entries
                              .map(
                                (entry) =>
                                Container(
                                  margin:
                                  const EdgeInsets.only(
                                    bottom: 8,
                                  ),
                                  padding:
                                  const EdgeInsets.all(
                                      10),
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        10),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          entry.value,
                                          style:
                                          const TextStyle(
                                            color:
                                            Color(
                                                0xFF6B7280),
                                            fontSize:
                                            13,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        onPressed:
                                            () {
                                          removeAttachment(
                                            entry.key,
                                          );
                                        },
                                        icon:
                                        const Icon(
                                          Icons.close,
                                          color:
                                          Color(
                                              0xFFEF4444),
                                          size:
                                          18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets.all(
                          16),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFFEEF2FF),
                        borderRadius:
                        BorderRadius.circular(
                            12),
                      ),
                      child: const Text(
                        "Our support team typically responds within 24-48 hours. You'll receive updates via email and app notifications.",
                        style: TextStyle(
                          color:
                          Color(0xFF6C5CE7),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton(
                        onPressed:
                        submitTicket,
                        style:
                        ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF6C5CE7),
                          foregroundColor:
                          Colors.white,
                          padding:
                          const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                        child: const Text(
                          'Submit Ticket',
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
}