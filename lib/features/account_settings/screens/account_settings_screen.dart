import 'package:flutter/material.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() =>
      _AccountSettingsScreenState();
}

class _AccountSettingsScreenState
    extends State<AccountSettingsScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController mobileController;
  late TextEditingController addressController;

  bool isEditing = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: 'Amit Sharma',
    );

    emailController = TextEditingController(
      text: 'amit.sharma@email.com',
    );

    mobileController = TextEditingController(
      text: '+91 98765 43210',
    );

    addressController = TextEditingController(
      text:
      'B-201, Green Valley Residency, Mumbai',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void handleSave() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
        Text('Profile updated successfully'),
      ),
    );

    setState(() {
      isEditing = false;
    });
  }

  Widget buildInputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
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
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: const Color(0xFF9CA3AF),
            ),
            filled: true,
            fillColor: Colors.transparent,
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
          const EdgeInsets.only(bottom: 40),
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
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Account Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage your account information',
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
                      child: Column(
                        children: [
                          Center(
                            child: Stack(
                              children: [
                                Container(
                                  width: 96,
                                  height: 96,
                                  decoration:
                                  const BoxDecoration(
                                    color: Color(
                                        0xFFEEF2FF),
                                    shape: BoxShape
                                        .circle,
                                  ),
                                  child:
                                  const Icon(
                                    Icons.person,
                                    size: 50,
                                    color: Color(
                                        0xFF6C5CE7),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child:
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration:
                                    const BoxDecoration(
                                      color: Color(
                                          0xFF6C5CE7),
                                      shape: BoxShape
                                          .circle,
                                    ),
                                    child:
                                    const Icon(
                                      Icons.camera_alt,
                                      color: Colors
                                          .white,
                                      size: 18,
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

                    buildCard(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Personal Information',
                            style:
                            TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight
                                  .w600,
                              color: Color(
                                  0xFF1F2937),
                            ),
                          ),
                          const SizedBox(
                              height: 16),

                          buildInputField(
                            label:
                            'Full Name',
                            icon:
                            Icons.person,
                            controller:
                            nameController,
                          ),

                          const SizedBox(
                              height: 16),

                          buildInputField(
                            label:
                            'Email Address',
                            icon:
                            Icons.email,
                            controller:
                            emailController,
                          ),

                          const SizedBox(
                              height: 16),

                          buildInputField(
                            label:
                            'Mobile Number',
                            icon:
                            Icons.phone,
                            controller:
                            mobileController,
                          ),

                          const SizedBox(
                              height: 16),

                          buildInputField(
                            label:
                            'Address',
                            icon:
                            Icons.location_on,
                            controller:
                            addressController,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/change-password',
                          );
                        },
                        icon: const Icon(
                          Icons.key,
                        ),
                        label: const Text(
                          'Change Password',
                        ),
                        style:
                        OutlinedButton.styleFrom(
                          foregroundColor:
                          const Color(
                              0xFFF59E0B),
                          side:
                          const BorderSide(
                            color: Color(
                                0xFFF59E0B),
                            width: 2,
                          ),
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
                      ),
                    ),

                    const SizedBox(height: 16),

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
                            'Edit Profile',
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