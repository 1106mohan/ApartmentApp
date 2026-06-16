import 'package:flutter/material.dart';

class EmergencySettingsScreen extends StatefulWidget {
  const EmergencySettingsScreen({super.key});

  @override
  State<EmergencySettingsScreen> createState() =>
      _EmergencySettingsScreenState();
}

class _EmergencySettingsScreenState
    extends State<EmergencySettingsScreen> {
  bool showAddForm = false;

  late TextEditingController nameController;
  late TextEditingController numberController;

  String selectedType = '';

  List<Map<String, dynamic>> contacts = [
    {
      "id": 1,
      "name": "Police Station",
      "number": "100",
      "type": "Police",
    },
    {
      "id": 2,
      "name": "Fire Department",
      "number": "101",
      "type": "Fire",
    },
    {
      "id": 3,
      "name": "Ambulance",
      "number": "108",
      "type": "Medical",
    },
    {
      "id": 4,
      "name": "Security Office",
      "number": "+91 98765 43210",
      "type": "Security",
    },
    {
      "id": 5,
      "name": "Apartment Manager",
      "number": "+91 98765 43211",
      "type": "Management",
    },
  ];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    numberController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    numberController.dispose();
    super.dispose();
  }

  void handleAdd() {
    if (nameController.text.trim().isEmpty ||
        numberController.text.trim().isEmpty ||
        selectedType.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );
      return;
    }

    setState(() {
      contacts.add({
        "id": DateTime.now()
            .millisecondsSinceEpoch,
        "name": nameController.text.trim(),
        "number": numberController.text.trim(),
        "type": selectedType,
      });

      nameController.clear();
      numberController.clear();
      selectedType = '';
      showAddForm = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Contact added successfully'),
      ),
    );
  }

  Future<void> handleDelete(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:
          const Text('Delete Contact'),
          content: const Text(
            'Are you sure you want to delete this contact?',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(
                      context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pop(
                      context, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      setState(() {
        contacts.removeWhere(
              (c) => c['id'] == id,
        );
      });
    }
  }

  Color getTypeBackground(
      String type) {
    switch (type) {
      case 'Police':
        return const Color(0xFFDBEAFE);
      case 'Fire':
        return const Color(0xFFFEE2E2);
      case 'Medical':
        return const Color(0xFFD1FAE5);
      case 'Security':
        return const Color(0xFFFEF3C7);
      case 'Management':
        return const Color(0xFFEEF2FF);
      default:
        return const Color(0xFFF8F9FD);
    }
  }

  Color getTypeTextColor(
      String type) {
    switch (type) {
      case 'Police':
        return const Color(0xFF3B82F6);
      case 'Fire':
        return const Color(0xFFEF4444);
      case 'Medical':
        return const Color(0xFF10B981);
      case 'Security':
        return const Color(0xFFF59E0B);
      case 'Management':
        return const Color(0xFF6C5CE7);
      default:
        return const Color(0xFF6B7280);
    }
  }

  Widget buildContactCard(
      Map<String, dynamic> contact) {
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
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        contact['name'],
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
                    ),
                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration:
                      BoxDecoration(
                        color:
                        getTypeBackground(
                          contact['type'],
                        ),
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),
                      child: Text(
                        contact['type'],
                        style: TextStyle(
                          color:
                          getTypeTextColor(
                            contact['type'],
                          ),
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.phone,
                      size: 16,
                      color:
                      Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      contact['number'],
                      style:
                      const TextStyle(
                        color: Color(
                            0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Container(
            decoration: BoxDecoration(
              color:
              const Color(0xFFEEF2FF),
              borderRadius:
              BorderRadius.circular(8),
            ),
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(
                    context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Edit feature coming soon'),
                  ),
                );
              },
              icon: const Icon(
                Icons.edit,
                color: Color(0xFF6C5CE7),
                size: 18,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Container(
            decoration: BoxDecoration(
              color:
              const Color(0xFFFEE2E2),
              borderRadius:
              BorderRadius.circular(8),
            ),
            child: IconButton(
              onPressed: () {
                handleDelete(
                    contact['id']);
              },
              icon: const Icon(
                Icons.delete,
                color: Color(0xFFEF4444),
                size: 18,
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
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(
              bottom: 40),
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
                        Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Emergency Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage emergency contacts',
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
                            0xFFFEE2E2),
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child: const Row(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Icon(
                            Icons.shield,
                            color: Color(
                                0xFFEF4444),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'These contacts will be displayed during emergency situations for quick access',
                              style:
                              TextStyle(
                                color: Color(
                                    0xFFEF4444),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    if (!showAddForm)
                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              showAddForm =
                              true;
                            });
                          },
                          icon: const Icon(
                            Icons.add,
                          ),
                          label: const Text(
                            'Add Emergency Contact',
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
                              vertical: 16,
                            ),
                          ),
                        ),
                      ),

                    if (showAddForm)
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets
                            .all(16),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(
                              16),
                          border:
                          Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Align(
                              alignment:
                              Alignment
                                  .centerLeft,
                              child: Text(
                                'Add Emergency Contact',
                              ),
                            ),
                            const SizedBox(
                                height: 16),

                            TextField(
                              controller:
                              nameController,
                              decoration:
                              const InputDecoration(
                                labelText:
                                'Contact Name',
                                hintText:
                                'e.g., Hospital Name',
                              ),
                            ),

                            const SizedBox(
                                height: 12),

                            TextField(
                              controller:
                              numberController,
                              keyboardType:
                              TextInputType.phone,
                              decoration:
                              const InputDecoration(
                                labelText:
                                'Phone Number',
                                hintText:
                                '+91 XXXXX XXXXX',
                              ),
                            ),

                            const SizedBox(
                                height: 12),

                            DropdownButtonFormField<
                                String>(
                              value:
                              selectedType
                                  .isEmpty
                                  ? null
                                  : selectedType,
                              decoration:
                              const InputDecoration(
                                labelText:
                                'Contact Type',
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value:
                                  'Police',
                                  child: Text(
                                      'Police'),
                                ),
                                DropdownMenuItem(
                                  value:
                                  'Fire',
                                  child: Text(
                                      'Fire'),
                                ),
                                DropdownMenuItem(
                                  value:
                                  'Medical',
                                  child: Text(
                                      'Medical'),
                                ),
                                DropdownMenuItem(
                                  value:
                                  'Security',
                                  child: Text(
                                      'Security'),
                                ),
                                DropdownMenuItem(
                                  value:
                                  'Management',
                                  child: Text(
                                      'Management'),
                                ),
                              ],
                              onChanged:
                                  (value) {
                                setState(() {
                                  selectedType =
                                      value ??
                                          '';
                                });
                              },
                            ),

                            const SizedBox(
                                height: 16),

                            Row(
                              children: [
                                Expanded(
                                  child:
                                  OutlinedButton(
                                    onPressed:
                                        () {
                                      setState(
                                            () {
                                          showAddForm =
                                          false;
                                        },
                                      );
                                    },
                                    child:
                                    const Text(
                                      'Cancel',
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                    width:
                                    12),
                                Expanded(
                                  child:
                                  ElevatedButton(
                                    onPressed:
                                    handleAdd,
                                    child:
                                    const Text(
                                      'Add Contact',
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

                    ...contacts.map(
                          (contact) =>
                          Padding(
                            padding:
                            const EdgeInsets.only(
                                bottom:
                                12),
                            child:
                            buildContactCard(
                              contact,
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