import 'package:flutter/material.dart';

class EmergencyAlertScreen extends StatefulWidget {
  const EmergencyAlertScreen({super.key});

  @override
  State<EmergencyAlertScreen> createState() =>
      _EmergencyAlertScreenState();
}

class _EmergencyAlertScreenState
    extends State<EmergencyAlertScreen> {
  String alertType = "fire";
  String targetAudience = "all";

  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final List<AlertTypeModel> alertTypes = [
    AlertTypeModel(
      value: "fire",
      label: "Fire",
      color: Color(0xFFEF4444),
      icon: Icons.local_fire_department,
    ),
    AlertTypeModel(
      value: "security",
      label: "Security",
      color: Color(0xFFF59E0B),
      icon: Icons.shield,
    ),
    AlertTypeModel(
      value: "water",
      label: "Water Leakage",
      color: Color(0xFF3B82F6),
      icon: Icons.water_drop,
    ),
    AlertTypeModel(
      value: "power",
      label: "Power Failure",
      color: Color(0xFF8B5CF6),
      icon: Icons.bolt,
    ),
    AlertTypeModel(
      value: "medical",
      label: "Medical Emergency",
      color: Color(0xFFEC4899),
      icon: Icons.favorite,
    ),
    AlertTypeModel(
      value: "custom",
      label: "Custom",
      color: Color(0xFF6C5CE7),
      icon: Icons.edit,
    ),
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  AlertTypeModel get selectedAlert =>
      alertTypes.firstWhere(
            (e) => e.value == alertType,
      );

  void handlePreview() {
    final data = {
      "alertType": alertType,
      "title": titleController.text.isEmpty
          ? "${selectedAlert.label} Alert"
          : titleController.text,
      "description": descriptionController.text,
      "targetAudience": targetAudience,
      "priority": "critical",
      "category": "emergency",
    };

    Navigator.pushNamed(
      context,
      '/notice-preview',
      arguments: data,
    );
  }

  void handleSendAlert() {
    if (titleController.text.isEmpty &&
        alertType != "custom") {
      _showSuccessDialog(
        "Emergency Alert sent to all residents!",
      );
      return;
    }

    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty) {
      _showSuccessDialog(
        "Emergency Alert sent successfully!",
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Please fill in all required fields",
        ),
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Success"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: const Color(0xFFE5E7EB),
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x12000000),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            bottom: 80,
          ),
          child: Column(
            children: [
              _buildHeader(),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _buildAlertTypeSelection(),

                    if (alertType != "custom")
                      _buildAlertPreview(),

                    if (alertType == "custom")
                      _buildCustomFields(),

                    const SizedBox(height: 16),

                    _buildTargetAudience(),

                    const SizedBox(height: 16),

                    _buildWarningCard(),

                    const SizedBox(height: 16),

                    _buildActionButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        24,
        20,
        24,
        24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFEF4444),
            Color(0xFFDC2626),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back,
                  color: Colors.white70,
                ),
                SizedBox(width: 8),
                Text(
                  "Back",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.white,
                size: 32,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Emergency Alert",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            "Send urgent alert to residents",
            style: TextStyle(
              color:
              Colors.white.withOpacity(.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertTypeSelection() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            "Alert Type *",
            style: TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: alertTypes.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              final type = alertTypes[index];

              final selected =
                  alertType == type.value;

              return InkWell(
                onTap: () {
                  setState(() {
                    alertType = type.value;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(
                        0xFFFEF2F2)
                        : const Color(
                        0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(
                        16),
                    border: Border.all(
                      width: 2,
                      color: selected
                          ? const Color(
                          0xFFEF4444)
                          : const Color(
                          0xFFE5E7EB),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration:
                        BoxDecoration(
                          color: type.color
                              .withOpacity(
                              0.15),
                          borderRadius:
                          BorderRadius
                              .circular(
                              12),
                        ),
                        child: Icon(
                          type.icon,
                          color: type.color,
                          size: 26,
                        ),
                      ),
                      const SizedBox(
                          height: 10),
                      Padding(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 6,
                        ),
                        child: Text(
                          type.label,
                          textAlign:
                          TextAlign.center,
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF1F2937),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAlertPreview() {
    return Container(
      margin: const EdgeInsets.only(
        top: 16,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: selectedAlert.color
            .withOpacity(0.1),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          width: 2,
          color: selectedAlert.color,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                selectedAlert.icon,
                size: 32,
                color: selectedAlert.color,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    Text(
                      "${selectedAlert.label} Alert",
                      style: TextStyle(
                        color:
                        selectedAlert.color,
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Quick alert template ready to send",
                      style: TextStyle(
                        color:
                        Color(0xFF6B7280),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            "Emergency alert will be sent immediately to all residents via push notification, in-app alert, and SMS.",
            style: TextStyle(
              color: Color(0xFF1F2937),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomFields() {
    return Column(
      children: [
        const SizedBox(height: 16),

        Container(
          decoration: cardDecoration(),
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: titleController,
            decoration: const InputDecoration(
              border: InputBorder.none,
              labelText: "Alert Title *",
              hintText: "Enter alert title",
            ),
          ),
        ),

        const SizedBox(height: 16),

        Container(
          decoration: cardDecoration(),
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller:
            descriptionController,
            maxLines: 5,
            decoration: const InputDecoration(
              border: InputBorder.none,
              labelText:
              "Alert Description *",
              hintText:
              "Enter alert details",
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTargetAudience() {
    final options = [
      {
        "value": "all",
        "label":
        "All Residents (Recommended)"
      },
      {
        "value": "blocks",
        "label": "Specific Blocks"
      },
      {
        "value": "flats",
        "label": "Selected Flats"
      },
    ];

    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            "Send To *",
            style: TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 12),

          ...options.map(
                (option) => RadioListTile(
              value: option["value"],
              groupValue:
              targetAudience,
              activeColor:
              const Color(0xFFEF4444),
              title: Text(
                option["label"]!,
              ),
              onChanged: (value) {
                setState(() {
                  targetAudience =
                      value.toString();
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF3C7),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFF59E0B),
          width: 2,
        ),
      ),
      child: const Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber,
            color: Color(0xFFF59E0B),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  "Emergency alerts are sent immediately",
                  style: TextStyle(
                    color:
                    Color(0xFF92400E),
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "This alert will be delivered via all channels (Push, In-App, SMS) and cannot be cancelled once sent.",
                  style: TextStyle(
                    color:
                    Color(0xFF92400E),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        if (alertType == "custom")
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: handlePreview,
              icon: const Icon(
                Icons.visibility,
                color:
                Color(0xFF6C5CE7),
              ),
              label: const Text(
                "Preview",
                style: TextStyle(
                  color:
                  Color(0xFF6C5CE7),
                ),
              ),
              style:
              OutlinedButton.styleFrom(
                minimumSize:
                const Size.fromHeight(
                    56),
                side: const BorderSide(
                  color:
                  Color(0xFF6C5CE7),
                  width: 2,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius
                      .circular(
                      16),
                ),
              ),
            ),
          ),

        if (alertType == "custom")
          const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed:
            handleSendAlert,
            icon: const Icon(
              Icons.send,
              color: Colors.white,
            ),
            label: const Text(
              "Send Alert Now",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              const Color(
                  0xFFEF4444),
              minimumSize:
              const Size.fromHeight(
                  56),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius
                    .circular(16),
              ),
              elevation: 8,
            ),
          ),
        ),
      ],
    );
  }
}

class AlertTypeModel {
  final String value;
  final String label;
  final Color color;
  final IconData icon;

  AlertTypeModel({
    required this.value,
    required this.label,
    required this.color,
    required this.icon,
  });
}