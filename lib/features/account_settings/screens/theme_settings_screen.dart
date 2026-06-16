import 'package:flutter/material.dart';

class ThemeSettingsScreen extends StatefulWidget {
  const ThemeSettingsScreen({super.key});

  @override
  State<ThemeSettingsScreen> createState() =>
      _ThemeSettingsScreenState();
}

class _ThemeSettingsScreenState
    extends State<ThemeSettingsScreen> {
  String selectedTheme = 'light';

  final List<Map<String, dynamic>> themes = [
    {
      'id': 'light',
      'name': 'Light Mode',
      'description': 'Classic bright theme',
      'icon': Icons.light_mode,
    },
    {
      'id': 'dark',
      'name': 'Dark Mode',
      'description': 'Easy on the eyes',
      'icon': Icons.dark_mode,
    },
    {
      'id': 'system',
      'name': 'System Default',
      'description': 'Match device settings',
      'icon': Icons.computer,
    },
  ];

  void handleSave() {
    final theme = themes.firstWhere(
          (t) => t['id'] == selectedTheme,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Theme changed to ${theme['name']}',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildThemePreview(
      Map<String, dynamic> theme) {
    final String id = theme['id'];

    if (id == 'dark') {
      return Container(
        height: 96,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2937),
          borderRadius:
          BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color:
                      const Color(0xFF374151),
                      borderRadius:
                      BorderRadius.circular(
                          4),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 64,
                  height: 12,
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFF374151),
                    borderRadius:
                    BorderRadius.circular(
                        4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color:
                  const Color(0xFF374151),
                  borderRadius:
                  BorderRadius.circular(
                      6),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (id == 'system') {
      return Container(
        height: 96,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Colors.white,
              Color(0xFF1F2937),
            ],
          ),
          borderRadius:
          BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color:
                      const Color(0xFFF8F9FD),
                      borderRadius:
                      BorderRadius.circular(
                          4),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 64,
                  height: 12,
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(
                        4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color:
                  const Color(0xFFF8F9FD),
                  borderRadius:
                  BorderRadius.circular(
                      6),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: 96,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(
                        4),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 64,
                height: 12,
                decoration: BoxDecoration(
                  color:
                  const Color(0xFFF8F9FD),
                  borderRadius:
                  BorderRadius.circular(
                      4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color:
                const Color(0xFFF8F9FD),
                borderRadius:
                BorderRadius.circular(
                    6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildThemeCard(
      Map<String, dynamic> theme) {
    final bool isSelected =
        selectedTheme == theme['id'];

    return InkWell(
      onTap: () {
        setState(() {
          selectedTheme = theme['id'];
        });
      },
      borderRadius:
      BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFEEF2FF)
              : Colors.white,
          borderRadius:
          BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF6C5CE7)
                : const Color(0xFFE5E7EB),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? const Color(
                        0xFF6C5CE7)
                        : const Color(
                        0xFFF8F9FD),
                  ),
                  child: Icon(
                    theme['icon'],
                    color: isSelected
                        ? Colors.white
                        : const Color(
                        0xFF6B7280),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      Text(
                        theme['name'],
                        style:
                        const TextStyle(
                          color: Color(
                              0xFF1F2937),
                          fontSize: 15,
                          fontWeight:
                          FontWeight
                              .w500,
                        ),
                      ),
                      const SizedBox(
                          height: 2),
                      Text(
                        theme[
                        'description'],
                        style:
                        const TextStyle(
                          color: Color(
                              0xFF6B7280),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color:
                    Color(0xFF6C5CE7),
                    size: 24,
                  ),
              ],
            ),

            const SizedBox(height: 12),

            buildThemePreview(theme),
          ],
        ),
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
                      'Theme Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Customize your app appearance',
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
                        boxShadow: [
                          BoxShadow(
                            color: Colors
                                .black
                                .withOpacity(
                                0.05),
                            blurRadius:
                            8,
                            offset:
                            const Offset(
                                0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Text(
                            'Choose Theme',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize:
                              18,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),

                          const SizedBox(
                              height: 16),

                          ...themes.map(
                                (theme) =>
                                Padding(
                                  padding:
                                  const EdgeInsets.only(
                                      bottom:
                                      12),
                                  child:
                                  buildThemeCard(
                                    theme,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width:
                      double.infinity,
                      child:
                      ElevatedButton(
                        onPressed:
                        handleSave,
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
                          'Apply Theme',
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