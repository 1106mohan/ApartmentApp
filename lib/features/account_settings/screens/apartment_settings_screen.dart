import 'package:flutter/material.dart';

class ApartmentSettingsScreen extends StatefulWidget {
  const ApartmentSettingsScreen({super.key});

  @override
  State<ApartmentSettingsScreen> createState() =>
      _ApartmentSettingsScreenState();
}

class _ApartmentSettingsScreenState
    extends State<ApartmentSettingsScreen> {
  late TextEditingController apartmentNameController;
  late TextEditingController addressController;
  late TextEditingController totalBlocksController;
  late TextEditingController totalFlatsController;
  late TextEditingController contactNumberController;
  late TextEditingController emailController;
  late TextEditingController establishedYearController;
  late TextEditingController maintenanceDayController;

  bool isEditing = false;

  @override
  void initState() {
    super.initState();

    apartmentNameController =
        TextEditingController(
          text: 'Green Valley Residency',
        );

    addressController =
        TextEditingController(
          text:
          '123 MG Road, Bangalore, Karnataka - 560001',
        );

    totalBlocksController =
        TextEditingController(
          text: '4',
        );

    totalFlatsController =
        TextEditingController(
          text: '48',
        );

    contactNumberController =
        TextEditingController(
          text: '+91 80 1234 5678',
        );

    emailController =
        TextEditingController(
          text: 'admin@greenvalley.com',
        );

    establishedYearController =
        TextEditingController(
          text: '2018',
        );

    maintenanceDayController =
        TextEditingController(
          text: '5',
        );
  }

  @override
  void dispose() {
    apartmentNameController.dispose();
    addressController.dispose();
    totalBlocksController.dispose();
    totalFlatsController.dispose();
    contactNumberController.dispose();
    emailController.dispose();
    establishedYearController.dispose();
    maintenanceDayController.dispose();
    super.dispose();
  }

  void handleSave() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Apartment details updated successfully',
        ),
      ),
    );

    setState(() {
      isEditing = false;
    });
  }

  Widget buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType =
        TextInputType.text,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          enabled: isEditing,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: const Color(0xFF9CA3AF),
            ),
            border: OutlineInputBorder(
              borderRadius:
              BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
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
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          child,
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
                      'Apartment Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage apartment information',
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
                    buildCard(
                      title:
                      'Basic Information',
                      child: Column(
                        children: [
                          buildTextField(
                            label:
                            'Apartment Name',
                            icon:
                            Icons.apartment,
                            controller:
                            apartmentNameController,
                          ),

                          const SizedBox(
                              height: 16),

                          buildTextField(
                            label: 'Address',
                            icon: Icons
                                .location_on,
                            controller:
                            addressController,
                            maxLines: 2,
                          ),

                          const SizedBox(
                              height: 16),

                          Row(
                            children: [
                              Expanded(
                                child:
                                buildTextField(
                                  label:
                                  'Total Blocks',
                                  icon:
                                  Icons.apartment,
                                  controller:
                                  totalBlocksController,
                                  keyboardType:
                                  TextInputType.number,
                                ),
                              ),

                              const SizedBox(
                                  width:
                                  12),

                              Expanded(
                                child:
                                buildTextField(
                                  label:
                                  'Total Flats',
                                  icon:
                                  Icons.people,
                                  controller:
                                  totalFlatsController,
                                  keyboardType:
                                  TextInputType.number,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height: 16),

                          buildTextField(
                            label:
                            'Contact Number',
                            icon:
                            Icons.phone,
                            controller:
                            contactNumberController,
                            keyboardType:
                            TextInputType.phone,
                          ),

                          const SizedBox(
                              height: 16),

                          buildTextField(
                            label:
                            'Email Address',
                            icon:
                            Icons.email,
                            controller:
                            emailController,
                            keyboardType:
                            TextInputType.emailAddress,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    buildCard(
                      title:
                      'Additional Details',
                      child: Column(
                        children: [
                          buildTextField(
                            label:
                            'Established Year',
                            icon: Icons
                                .calendar_month,
                            controller:
                            establishedYearController,
                            keyboardType:
                            TextInputType.number,
                          ),

                          const SizedBox(
                              height: 16),

                          buildTextField(
                            label:
                            'Maintenance Due Day',
                            icon:
                            Icons.receipt,
                            controller:
                            maintenanceDayController,
                            keyboardType:
                            TextInputType.number,
                            hint:
                            'Day of month (1-31)',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (!isEditing)
                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isEditing =
                              true;
                            });
                          },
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
                            'Edit Details',
                          ),
                        ),
                      ),

                    if (isEditing)
                      Row(
                        children: [
                          Expanded(
                            child:
                            OutlinedButton(
                              onPressed:
                                  () {
                                setState(
                                      () {
                                    isEditing =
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
                              width: 12),

                          Expanded(
                            child:
                            ElevatedButton.icon(
                              onPressed:
                              handleSave,
                              icon:
                              const Icon(
                                Icons.save,
                              ),
                              label:
                              const Text(
                                'Save Changes',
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