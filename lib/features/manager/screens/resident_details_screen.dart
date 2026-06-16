import 'package:flutter/material.dart';

class ResidentDetailsScreen extends StatefulWidget {
  const ResidentDetailsScreen({super.key});

  @override
  State<ResidentDetailsScreen> createState() =>
      _ResidentDetailsScreenState();
}

class _ResidentDetailsScreenState
    extends State<ResidentDetailsScreen> {
  final Map<String, dynamic> resident = {
    "name": "Ramesh Kumar",
    "flat": "A-101",
    "email": "ramesh@gmail.com",
    "mobile": "+91 9876543210",
    "type": "owner",
  };

  final List<String> familyMembers = [
    "Priya Kumar",
    "Arjun Kumar",
  ];

  final List<Map<String, String>> vehicles = [
    {
      "number": "MH 01 AB 1234",
      "type": "Car",
    }
  ];

  void _editDetails() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Edit Details Clicked'),
      ),
    );
  }

  void _changeFlat() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Change Flat Clicked'),
      ),
    );
  }

  Future<void> _deactivateResident() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Deactivate Resident'),
          content: const Text(
            'Are you sure you want to deactivate this resident?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Deactivate'),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resident Deactivated'),
        ),
      );
    }
  }

  Widget buildInfoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF6C5CE7),
            size: 20,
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
                  color: Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildSectionCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget buildActionButton({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required Color textColor,
    Color? borderColor,
    bool outlined = false,
  }) {
    if (outlined) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon),
          label: Text(title),
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: BorderSide(
              color: borderColor!,
              width: 2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(12),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final residentType =
    resident["type"].toString();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(bottom: 80),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  12,
                  24,
                  96,
                ),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment:
                      Alignment.centerLeft,
                      child: TextButton.icon(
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
                          style: TextStyle(
                            color:
                            Colors.white70,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration:
                          BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius
                                .circular(
                                16),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors
                                    .black12,
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              resident["name"]
                                  .toString()[0]
                                  .toUpperCase(),
                              style:
                              const TextStyle(
                                fontSize: 28,
                                color: Color(
                                    0xFF6C5CE7),
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                            width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                resident["name"],
                                style:
                                const TextStyle(
                                  color: Colors
                                      .white,
                                  fontSize: 24,
                                  fontWeight:
                                  FontWeight
                                      .w600,
                                ),
                              ),
                              const SizedBox(
                                  height: 4),
                              Text(
                                'Flat ${resident["flat"]}',
                                style:
                                const TextStyle(
                                  color: Colors
                                      .white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(0, -64),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      buildSectionCard(
                        title:
                        'Contact Information',
                        child: Column(
                          children: [
                            buildInfoTile(
                              icon: Icons.email,
                              title: 'Email',
                              value:
                              resident["email"],
                            ),
                            const SizedBox(
                                height: 16),
                            buildInfoTile(
                              icon: Icons.phone,
                              title: 'Phone',
                              value: resident[
                              "mobile"],
                            ),
                          ],
                        ),
                      ),

                      buildSectionCard(
                        title: 'Resident Type',
                        child: Container(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration:
                          BoxDecoration(
                            color: const Color(
                                0xFFEEF2FF),
                            borderRadius:
                            BorderRadius
                                .circular(
                                10),
                          ),
                          child: Text(
                            residentType[0]
                                .toUpperCase() +
                                residentType
                                    .substring(
                                    1),
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                        ),
                      ),

                      buildSectionCard(
                        title:
                        'Vehicle Information',
                        child: Column(
                          children: vehicles
                              .map(
                                (vehicle) =>
                                Container(
                                  margin:
                                  const EdgeInsets
                                      .only(
                                      bottom:
                                      8),
                                  padding:
                                  const EdgeInsets
                                      .all(
                                      12),
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons
                                                .directions_car,
                                            color:
                                            Color(
                                                0xFF6C5CE7),
                                          ),
                                          const SizedBox(
                                              width:
                                              8),
                                          Text(
                                            vehicle[
                                            "number"]!,
                                            style:
                                            const TextStyle(
                                              color:
                                              Color(
                                                  0xFF1F2937),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        vehicle[
                                        "type"]!,
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF6B7280),
                                          fontSize:
                                          13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          )
                              .toList(),
                        ),
                      ),

                      buildSectionCard(
                        title:
                        'Family Members',
                        child: Column(
                          children:
                          familyMembers
                              .map(
                                (member) =>
                                Container(
                                  width: double
                                      .infinity,
                                  margin:
                                  const EdgeInsets
                                      .only(
                                      bottom:
                                      8),
                                  padding:
                                  const EdgeInsets
                                      .all(
                                      12),
                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFFF8F9FD),
                                    borderRadius:
                                    BorderRadius.circular(
                                        12),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons
                                            .groups,
                                        color:
                                        Color(
                                            0xFF6C5CE7),
                                      ),
                                      const SizedBox(
                                          width:
                                          8),
                                      Text(
                                        member,
                                        style:
                                        const TextStyle(
                                          color:
                                          Color(
                                              0xFF1F2937),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                          )
                              .toList(),
                        ),
                      ),

                      buildActionButton(
                        title:
                        'Edit Details',
                        icon: Icons.edit,
                        onPressed:
                        _editDetails,
                        backgroundColor:
                        const Color(
                            0xFF6C5CE7),
                        textColor:
                        Colors.white,
                      ),

                      const SizedBox(
                          height: 12),

                      buildActionButton(
                        title:
                        'Change Flat',
                        icon: Icons.home,
                        onPressed:
                        _changeFlat,
                        backgroundColor:
                        const Color(
                            0xFF10B981),
                        textColor:
                        Colors.white,
                      ),

                      const SizedBox(
                          height: 12),

                      buildActionButton(
                        title:
                        'Deactivate',
                        icon:
                        Icons.cancel_outlined,
                        onPressed:
                        _deactivateResident,
                        backgroundColor:
                        Colors.white,
                        textColor:
                        const Color(
                            0xFFEF4444),
                        borderColor:
                        const Color(
                            0xFFEF4444),
                        outlined: true,
                      ),
                    ],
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