import 'package:flutter/material.dart';

class LogoutConfirmationDialog
    extends StatelessWidget {
  const LogoutConfirmationDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding:
      const EdgeInsets.all(24),
      child: Container(
        width: double.infinity,
        constraints:
        const BoxConstraints(
          maxWidth: 380,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(
              24),
        ),
        child: Padding(
          padding:
          const EdgeInsets.all(24),
          child: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration:
                    const BoxDecoration(
                      color: Color(
                          0xFFFEE2E2),
                      shape:
                      BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(
                          0xFFEF4444),
                      size: 26,
                    ),
                  ),

                  const Spacer(),

                  InkWell(
                    onTap: () {
                      Navigator.pop(
                          context);
                    },
                    borderRadius:
                    BorderRadius
                        .circular(
                        20),
                    child:
                    Container(
                      width: 32,
                      height: 32,
                      decoration:
                      BoxDecoration(
                        color: const Color(
                            0xFFF8F9FD),
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),
                      child:
                      const Icon(
                        Icons.close,
                        size: 18,
                        color: Color(
                            0xFF6B7280),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                  height: 16),

              const Align(
                alignment:
                Alignment
                    .centerLeft,
                child: Text(
                  'Logout Confirmation',
                  style:
                  TextStyle(
                    fontSize: 22,
                    fontWeight:
                    FontWeight
                        .w600,
                    color: Color(
                        0xFF1F2937),
                  ),
                ),
              ),

              const SizedBox(
                  height: 8),

              const Text(
                "Are you sure you want to logout? You'll need to sign in again to access your account.",
                style: TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),

              const SizedBox(
                  height: 24),

              SizedBox(
                width:
                double.infinity,
                child:
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(
                        context);

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                          (route) => false,
                    );
                  },
                  icon: const Icon(
                    Icons.logout,
                  ),
                  label: const Text(
                    'Yes, Logout',
                  ),
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                        0xFFEF4444),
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
                          14),
                    ),
                  ),
                ),
              ),

              const SizedBox(
                  height: 12),

              SizedBox(
                width:
                double.infinity,
                child:
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                        context);
                  },
                  style:
                  ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor:
                    const Color(
                        0xFFF8F9FD),
                    foregroundColor:
                    const Color(
                        0xFF6B7280),
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          14),
                    ),
                  ),
                  child: const Text(
                    'Cancel',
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