import 'package:flutter/material.dart';

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  State<SecuritySettingsScreen> createState() =>
      _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState
    extends State<SecuritySettingsScreen> {
  bool twoFactorAuth = false;
  bool biometricLogin = true;
  bool rememberDevice = true;

  Widget buildToggleTile({
    required String title,
    required String description,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius:
              BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 20,
              color: const Color(0xFF6C5CE7),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 14,
                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            activeColor:
            const Color(0xFF10B981),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget buildNavigationTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(16),
      child: Container(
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
              color: Colors.black
                  .withOpacity(0.05),
              blurRadius: 8,
              offset:
              const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration:
              BoxDecoration(
                color:
                const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius
                    .circular(
                    12),
              ),
              child: Icon(
                icon,
                color:
                const Color(
                    0xFF6C5CE7),
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style:
                const TextStyle(
                  color: Color(
                      0xFF1F2937),
                  fontSize: 14,
                ),
              ),
            ),

            const Icon(
              Icons.chevron_right,
              color:
              Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            16),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),
            blurRadius: 8,
            offset:
            const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
            const TextStyle(
              color:
              Color(0xFF1F2937),
              fontSize: 18,
              fontWeight:
              FontWeight.w600,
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
        child:
        SingleChildScrollView(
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
                      'Security Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Manage your security preferences',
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
                    buildCard(
                      title:
                      'Authentication',
                      child: Column(
                        children: [
                          buildToggleTile(
                            title:
                            'Two-Factor Authentication',
                            description:
                            'Add an extra layer of security',
                            icon:
                            Icons.shield_outlined,
                            value:
                            twoFactorAuth,
                            onChanged:
                                (value) {
                              setState(
                                    () {
                                  twoFactorAuth =
                                      value;
                                },
                              );
                            },
                          ),

                          const SizedBox(
                              height: 10),

                          buildToggleTile(
                            title:
                            'Biometric Login',
                            description:
                            'Use fingerprint or face ID',
                            icon:
                            Icons.smartphone,
                            value:
                            biometricLogin,
                            onChanged:
                                (value) {
                              setState(
                                    () {
                                  biometricLogin =
                                      value;
                                },
                              );
                            },
                          ),

                          const SizedBox(
                              height: 10),

                          buildToggleTile(
                            title:
                            'Remember Device',
                            description:
                            'Stay logged in on this device',
                            icon:
                            Icons.monitor,
                            value:
                            rememberDevice,
                            onChanged:
                                (value) {
                              setState(
                                    () {
                                  rememberDevice =
                                      value;
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    buildNavigationTile(
                      title:
                      'Active Sessions',
                      icon:
                      Icons.monitor,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/active-sessions',
                        );
                      },
                    ),

                    const SizedBox(
                        height: 12),

                    buildNavigationTile(
                      title:
                      'Login History',
                      icon:
                      Icons.history,
                      onTap: () {
                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Login History coming soon',
                            ),
                          ),
                        );
                      },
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