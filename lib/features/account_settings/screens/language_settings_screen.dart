import 'package:flutter/material.dart';

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  State<LanguageSettingsScreen> createState() =>
      _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState
    extends State<LanguageSettingsScreen> {
  String selectedLanguage = 'english';

  final List<Map<String, String>> languages = [
    {
      'id': 'english',
      'name': 'English',
      'nativeName': 'English',
    },
    {
      'id': 'tamil',
      'name': 'Tamil',
      'nativeName': 'தமிழ்',
    },
    {
      'id': 'hindi',
      'name': 'Hindi',
      'nativeName': 'हिन्दी',
    },
    {
      'id': 'telugu',
      'name': 'Telugu',
      'nativeName': 'తెలుగు',
    },
    {
      'id': 'kannada',
      'name': 'Kannada',
      'nativeName': 'ಕನ್ನಡ',
    },
    {
      'id': 'malayalam',
      'name': 'Malayalam',
      'nativeName': 'മലയാളം',
    },
  ];

  void handleSave() {
    final selected = languages.firstWhere(
          (language) =>
      language['id'] ==
          selectedLanguage,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          'Language changed to ${selected['name']}',
        ),
      ),
    );

    Navigator.pop(context);
  }

  Widget buildLanguageCard(
      Map<String, String> language) {
    final bool isSelected =
        selectedLanguage ==
            language['id'];

    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage =
          language['id']!;
        });
      },
      borderRadius:
      BorderRadius.circular(12),
      child: Container(
        padding:
        const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(
              0xFFEEF2FF)
              : Colors.white,
          borderRadius:
          BorderRadius.circular(
              12),
          border: Border.all(
            color: isSelected
                ? const Color(
                0xFF6C5CE7)
                : const Color(
                0xFFE5E7EB),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration:
              BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? const Color(
                    0xFF6C5CE7)
                    : const Color(
                    0xFFF8F9FD),
              ),
              child: Icon(
                Icons.language,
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
                    language['name']!,
                    style:
                    const TextStyle(
                      fontSize: 15,
                      color: Color(
                          0xFF1F2937),
                      fontWeight:
                      FontWeight
                          .w500,
                    ),
                  ),
                  const SizedBox(
                      height: 2),
                  Text(
                    language[
                    'nativeName']!,
                    style:
                    const TextStyle(
                      fontSize: 13,
                      color: Color(
                          0xFF6B7280),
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
            bottom: 40,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets
                    .fromLTRB(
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
                    Alignment
                        .topLeft,
                    end: Alignment
                        .bottomRight,
                    colors: [
                      Color(
                          0xFF6C5CE7),
                      Color(
                          0xFF5B4CD4),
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
                        Icons
                            .arrow_back,
                        color: Colors
                            .white70,
                      ),
                      label:
                      const Text(
                        'Back',
                        style:
                        TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    const Text(
                      'Language Settings',
                      style:
                      TextStyle(
                        color: Colors
                            .white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    const Text(
                      'Choose your preferred language',
                      style:
                      TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets
                    .all(24),
                child: Column(
                  children: [
                    Container(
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
                        children:
                        languages
                            .map(
                              (language) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    10),
                                child:
                                buildLanguageCard(
                                  language,
                                ),
                              ),
                        )
                            .toList(),
                      ),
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
                            0xFFFEF3C7),
                        borderRadius:
                        BorderRadius
                            .circular(
                            12),
                      ),
                      child: const Text(
                        'App will restart to apply the new language settings',
                        style: TextStyle(
                          color:
                          Color(0xFFF59E0B),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 16),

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
                          'Save Language',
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