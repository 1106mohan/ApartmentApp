import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {

  final TextEditingController newPasswordController =
  TextEditingController();

  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool showNewPassword = false;
  bool showConfirmPassword = false;

  static const primaryColor =
  Color(0xFF6C5CE7);

  static const backgroundColor =
  Color(0xFFF8F9FD);

  String get password =>
      newPasswordController.text;

  bool get hasMinLength =>
      password.length >= 8;

  bool get hasUppercase =>
      RegExp(r'[A-Z]').hasMatch(password);

  bool get hasLowercase =>
      RegExp(r'[a-z]').hasMatch(password);

  bool get hasNumber =>
      RegExp(r'[0-9]').hasMatch(password);

  bool get hasSpecial =>
      RegExp(r'[!@#\$%^&*(),.?":{}|<>]')
          .hasMatch(password);

  bool get passwordValid =>
      hasMinLength &&
          hasUppercase &&
          hasLowercase &&
          hasNumber &&
          hasSpecial;

  bool get passwordMatch =>
      password ==
          confirmPasswordController.text &&
          confirmPasswordController
              .text
              .isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: Color(0xFF6B7280),
                ),
                label: const Text(
                  "Back",
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Reset Password",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight:
                  FontWeight.bold,
                  color: Color(0xFF1F2937),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Create a strong password for your account",
                style: TextStyle(
                  color: Color(0xFF6B7280),
                ),
              ),

              const SizedBox(height: 30),

              _passwordField(
                title: "New Password",
                controller:
                newPasswordController,
                obscure:
                !showNewPassword,
                toggle: () {
                  setState(() {
                    showNewPassword =
                    !showNewPassword;
                  });
                },
              ),

              const SizedBox(height: 20),

              _passwordField(
                title:
                "Confirm Password",
                controller:
                confirmPasswordController,
                obscure:
                !showConfirmPassword,
                toggle: () {
                  setState(() {
                    showConfirmPassword =
                    !showConfirmPassword;
                  });
                },
              ),

              const SizedBox(height: 20),

              if (confirmPasswordController
                  .text
                  .isNotEmpty)
                Container(
                  padding:
                  const EdgeInsets.all(
                      14),
                  decoration:
                  BoxDecoration(
                    color: passwordMatch
                        ? const Color(
                        0xFFD1FAE5)
                        : const Color(
                        0xFFFEE2E2),
                    borderRadius:
                    BorderRadius
                        .circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        passwordMatch
                            ? Icons.check_circle
                            : Icons.cancel,
                        color:
                        passwordMatch
                            ? Colors
                            .green
                            : Colors.red,
                      ),
                      const SizedBox(
                          width: 10),
                      Text(
                        passwordMatch
                            ? "Passwords Match"
                            : "Passwords Do Not Match",
                        style:
                        TextStyle(
                          color:
                          passwordMatch
                              ? Colors
                              .green
                              : Colors
                              .red,
                          fontWeight:
                          FontWeight
                              .w600,
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              Container(
                padding:
                const EdgeInsets.all(
                    18),
                decoration:
                BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius
                      .circular(18),
                  border: Border.all(
                    color: const Color(
                        0xFFE5E7EB),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [

                    const Text(
                      "Password Requirements",
                      style: TextStyle(
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 15),

                    buildRequirement(
                      "At least 8 characters",
                      hasMinLength,
                    ),

                    buildRequirement(
                      "Contains uppercase letter",
                      hasUppercase,
                    ),

                    buildRequirement(
                      "Contains lowercase letter",
                      hasLowercase,
                    ),

                    buildRequirement(
                      "Contains number",
                      hasNumber,
                    ),

                    buildRequirement(
                      "Contains special character",
                      hasSpecial,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed:
                  passwordValid &&
                      passwordMatch
                      ? () {

                    showDialog(
                      context:
                      context,
                      builder:
                          (_) =>
                          AlertDialog(
                            title:
                            const Text(
                              "Success",
                            ),
                            content:
                            const Text(
                              "Password Reset Successfully",
                            ),
                            actions: [
                              TextButton(
                                onPressed:
                                    () {

                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/login',
                                        (route) =>
                                    false,
                                  );
                                },
                                child:
                                const Text(
                                  "OK",
                                ),
                              ),
                            ],
                          ),
                    );
                  }
                      : null,

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    primaryColor,
                    foregroundColor:
                    Colors.white,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          18),
                    ),
                  ),

                  child: const Text(
                    "Save Password",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRequirement(
      String title,
      bool met) {
    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 10),
      child: Row(
        children: [

          Icon(
            met
                ? Icons.check_circle
                : Icons.cancel,
            size: 18,
            color: met
                ? Colors.green
                : Colors.grey,
          ),

          const SizedBox(width: 10),

          Text(
            title,
            style: TextStyle(
              color: met
                  ? Colors.green
                  : const Color(
                  0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _passwordField({
    required String title,
    required TextEditingController
    controller,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            18),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              color:
              Color(0xFF6B7280),
            ),
          ),

          TextField(
            controller: controller,

            onChanged: (_) {
              setState(() {});
            },

            obscureText: obscure,

            decoration:
            InputDecoration(
              border:
              InputBorder.none,

              prefixIcon:
              const Icon(
                Icons.lock_outline,
              ),

              suffixIcon:
              IconButton(
                icon: Icon(
                  obscure
                      ? Icons
                      .visibility
                      : Icons
                      .visibility_off,
                ),
                onPressed: toggle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}