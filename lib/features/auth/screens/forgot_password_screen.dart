import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  bool isEmailSelected = true;

  final TextEditingController contactController =
  TextEditingController();

  static const Color primaryColor =
  Color(0xFF6C5CE7);

  static const Color backgroundColor =
  Color(0xFFF8F9FD);

  static const Color textColor =
  Color(0xFF1F2937);

  static const Color greyColor =
  Color(0xFF6B7280);

  static const Color borderColor =
  Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// Back Button
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: greyColor,
                ),
                label: const Text(
                  "Back",
                  style: TextStyle(
                    color: greyColor,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Title
              const Text(
                "Forgot Password?",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Don't worry! Enter your email or mobile number to receive OTP",
                style: TextStyle(
                  color: greyColor,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 35),

              /// Main Card
              Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                  border: Border.all(
                    color: borderColor,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.03),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    /// Toggle Buttons
                    Row(
                      children: [

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                isEmailSelected =
                                true;
                              });
                            },

                            icon: const Icon(
                              Icons.email,
                              size: 18,
                            ),

                            label:
                            const Text("Email"),

                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              isEmailSelected
                                  ? primaryColor
                                  : const Color(
                                  0xFFF3F4F6),

                              foregroundColor:
                              isEmailSelected
                                  ? Colors.white
                                  : greyColor,

                              elevation: 0,

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    12),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                isEmailSelected =
                                false;
                              });
                            },

                            icon: const Icon(
                              Icons.phone_android,
                              size: 18,
                            ),

                            label:
                            const Text("Mobile"),

                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              !isEmailSelected
                                  ? primaryColor
                                  : const Color(
                                  0xFFF3F4F6),

                              foregroundColor:
                              !isEmailSelected
                                  ? Colors.white
                                  : greyColor,

                              elevation: 0,

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    Align(
                      alignment:
                      Alignment.centerLeft,
                      child: Text(
                        isEmailSelected
                            ? "Email Address"
                            : "Mobile Number",
                        style: const TextStyle(
                          color: greyColor,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller:
                      contactController,

                      keyboardType:
                      isEmailSelected
                          ? TextInputType
                          .emailAddress
                          : TextInputType.phone,

                      decoration:
                      InputDecoration(
                        prefixIcon: Icon(
                          isEmailSelected
                              ? Icons.email
                              : Icons.phone,
                        ),

                        hintText:
                        isEmailSelected
                            ? "Enter your email"
                            : "Enter your mobile number",

                        filled: true,

                        fillColor:
                        const Color(
                            0xFFF9FAFB),

                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius
                              .circular(14),

                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// Send OTP Button
              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    Navigator.pushNamed(
                      context,
                      '/otp-verification',
                    );
                  },

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    primaryColor,

                    foregroundColor:
                    Colors.white,

                    elevation: 8,

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          18),
                    ),
                  ),

                  child: const Text(
                    "Send OTP",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Info Card
              Container(
                width: double.infinity,

                padding:
                const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: const Color(
                      0xFFEEF2FF),

                  borderRadius:
                  BorderRadius.circular(
                      16),

                  border: Border.all(
                    color:
                    const Color(0xFFC4B5FD),
                  ),
                ),

                child: const Text(
                  "You will receive a 6-digit verification code",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight:
                    FontWeight.w500,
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