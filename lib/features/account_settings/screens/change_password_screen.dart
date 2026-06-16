import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {
  late TextEditingController currentPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  bool showCurrentPassword = false;
  bool showNewPassword = false;
  bool showConfirmPassword = false;

  @override
  void initState() {
    super.initState();

    currentPasswordController =
        TextEditingController();

    newPasswordController =
        TextEditingController();

    confirmPasswordController =
        TextEditingController();
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void handleSubmit() {
    if (currentPasswordController.text
        .trim()
        .isEmpty ||
        newPasswordController.text
            .trim()
            .isEmpty ||
        confirmPasswordController.text
            .trim()
            .isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text('Please fill all fields'),
        ),
      );
      return;
    }

    if (newPasswordController.text !=
        confirmPasswordController.text) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'New passwords do not match',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Password updated successfully',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildPasswordField({
    required String label,
    required String hint,
    required TextEditingController
    controller,
    required bool obscureText,
    required VoidCallback onToggle,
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
            color: Colors.black.withOpacity(
              0.05,
            ),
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
            label,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: const Icon(
                Icons.lock,
                color: Color(0xFF9CA3AF),
              ),
              suffixIcon: IconButton(
                onPressed: onToggle,
                icon: Icon(
                  obscureText
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color:
                  const Color(0xFF9CA3AF),
                ),
              ),
              border:
              const OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRequirement(
      String text) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle,
          size: 14,
          color: Color(0xFF6C5CE7),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 12,
            ),
          ),
        ),
      ],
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
                      'Change Password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Update your password',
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
                const EdgeInsets.all(
                    24),
                child: Column(
                  children: [
                    buildPasswordField(
                      label:
                      'Current Password',
                      hint:
                      'Enter current password',
                      controller:
                      currentPasswordController,
                      obscureText:
                      !showCurrentPassword,
                      onToggle: () {
                        setState(() {
                          showCurrentPassword =
                          !showCurrentPassword;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 16),

                    buildPasswordField(
                      label:
                      'New Password',
                      hint:
                      'Enter new password',
                      controller:
                      newPasswordController,
                      obscureText:
                      !showNewPassword,
                      onToggle: () {
                        setState(() {
                          showNewPassword =
                          !showNewPassword;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 16),

                    buildPasswordField(
                      label:
                      'Confirm New Password',
                      hint:
                      'Confirm new password',
                      controller:
                      confirmPasswordController,
                      obscureText:
                      !showConfirmPassword,
                      onToggle: () {
                        setState(() {
                          showConfirmPassword =
                          !showConfirmPassword;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 16),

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
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Password Requirements:',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontSize:
                              14,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          const SizedBox(
                              height: 12),
                          buildRequirement(
                            'At least 8 characters long',
                          ),
                          const SizedBox(
                              height: 6),
                          buildRequirement(
                            'Contains uppercase and lowercase letters',
                          ),
                          const SizedBox(
                              height: 6),
                          buildRequirement(
                            'Contains at least one number',
                          ),
                          const SizedBox(
                              height: 6),
                          buildRequirement(
                            'Contains at least one special character',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton(
                        onPressed:
                        handleSubmit,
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
                          'Update Password',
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