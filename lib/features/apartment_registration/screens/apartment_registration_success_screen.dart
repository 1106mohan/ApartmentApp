import 'package:flutter/material.dart';

class ApartmentRegistrationSuccessScreen
    extends StatelessWidget {
  const ApartmentRegistrationSuccessScreen({
    super.key,
  });

  static const primaryColor =
  Color(0xFF6C5CE7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: Center(
        child: Padding(
          padding:
          const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [

              Container(
                width: 110,
                height: 110,
                decoration:
                const BoxDecoration(
                  color:
                  Color(0xFFD1FAE5),
                  shape:
                  BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color:
                  Color(0xFF10B981),
                  size: 60,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Apartment Registration Submitted",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight:
                  FontWeight.bold,
                  color:
                  Color(0xFF1F2937),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Your apartment registration has been submitted for verification.",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 30),

              Container(
                padding:
                const EdgeInsets.all(
                    18),
                decoration:
                BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius
                      .circular(20),
                  border: Border.all(
                    color:
                    const Color(
                        0xFFE5E7EB),
                  ),
                ),
                child: Column(
                  children: [

                    Row(
                      children: [

                        Container(
                          width: 50,
                          height: 50,
                          decoration:
                          BoxDecoration(
                            color: const Color(
                                0xFFFEF3C7),
                            borderRadius:
                            BorderRadius
                                .circular(
                                14),
                          ),
                          child:
                          const Icon(
                            Icons
                                .access_time,
                            color: Color(
                                0xFFF59E0B),
                          ),
                        ),

                        const SizedBox(
                            width: 15),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                "Approval Status",
                                style:
                                TextStyle(
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                  height:
                                  4),
                              Text(
                                "Pending Review",
                                style:
                                TextStyle(
                                  color:
                                  Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 16),

                    Container(
                      padding:
                      const EdgeInsets
                          .all(
                          14),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFFFEF3C7),
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child:
                      const Text(
                        "Your application is currently being reviewed. You will be notified once approved.",
                        style:
                        TextStyle(
                          color: Color(
                              0xFFF59E0B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width:
                double.infinity,
                height: 55,

                child:
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator
                        .pushNamed(
                      context,
                      '/apartment-approval-status',
                    );
                  },

                  icon: const Icon(
                      Icons.visibility),

                  label: const Text(
                    "Track Status",
                  ),

                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    primaryColor,
                    foregroundColor:
                    Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width:
                double.infinity,
                height: 55,

                child:
                OutlinedButton(
                  onPressed: () {
                    Navigator
                        .pushNamedAndRemoveUntil(
                      context,
                      '/login',
                          (route) =>
                      false,
                    );
                  },
                  child:
                  const Text(
                    "Back To Login",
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