import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OTPVerificationScreen extends StatefulWidget {
  const OTPVerificationScreen({super.key});

  @override
  State<OTPVerificationScreen> createState() =>
      _OTPVerificationScreenState();
}

class _OTPVerificationScreenState
    extends State<OTPVerificationScreen> {

  String otp = "";

  int timer = 60;

  bool canResend = false;

  Timer? countdownTimer;

  static const Color primaryColor =
  Color(0xFF6C5CE7);

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    countdownTimer =
        Timer.periodic(const Duration(seconds: 1),
                (timerObj) {

              if (timer > 0) {
                setState(() {
                  timer--;
                });
              } else {
                setState(() {
                  canResend = true;
                });

                timerObj.cancel();
              }
            });
  }

  void resendOTP() {
    setState(() {
      timer = 60;
      canResend = false;
      otp = "";
    });

    startTimer();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(
      width: 55,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 2,
        ),
      ),
    );

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              /// Back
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

              const SizedBox(height: 25),

              /// Icon
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFEEF2FF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield,
                    size: 45,
                    color: primaryColor,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  "OTP Verification",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight:
                    FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Enter the 6-digit code sent to",
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),

              const SizedBox(height: 4),

              const Center(
                child: Text(
                  "user@example.com",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              /// OTP Input
              Center(
                child: Pinput(
                  length: 6,

                  defaultPinTheme:
                  defaultPinTheme,

                  focusedPinTheme:
                  defaultPinTheme.copyWith(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(
                          14),
                      border: Border.all(
                        color: primaryColor,
                        width: 2,
                      ),
                    ),
                  ),

                  onCompleted: (value) {
                    otp = value;
                  },
                ),
              ),

              const SizedBox(height: 35),

              /// Resend
              Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [

                  Text(
                    canResend
                        ? "Didn't receive code?"
                        : "Resend code in",
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                    ),
                  ),

                  const SizedBox(width: 8),

                  canResend
                      ? GestureDetector(
                    onTap: resendOTP,
                    child: const Text(
                      "Resend",
                      style: TextStyle(
                        color:
                        primaryColor,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  )
                      : Text(
                    "00:${timer.toString().padLeft(2, '0')}",
                    style:
                    const TextStyle(
                      color:
                      primaryColor,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              /// Verify Button
              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    if (otp.length == 6) {

                      Navigator.pushNamed(
                        context,
                        '/reset-password',
                      );
                    }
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
                    "Verify OTP",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Info Card
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color:
                  const Color(0xFFFEF3C7),

                  borderRadius:
                  BorderRadius.circular(
                      16),

                  border: Border.all(
                    color:
                    const Color(0xFFFCD34D),
                  ),
                ),

                child: const Text(
                  "Please check your spam folder if you don't see the code",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF92400E),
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