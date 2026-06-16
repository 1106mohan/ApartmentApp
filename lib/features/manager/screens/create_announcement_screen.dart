import 'package:flutter/material.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  const CreateAnnouncementScreen({super.key});

  @override
  State<CreateAnnouncementScreen> createState() =>
      _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState
    extends State<CreateAnnouncementScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController =
  TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  String category = "general";
  String priority = "normal";
  String targetAudience = "all";

  List<String> selectedBlocks = [];
  List<String> selectedFlats = [];
  List<String> selectedResidents = [];

  String sendTiming = "immediate";
  String scheduledDate = "";
  String scheduledTime = "";

  String blockFilter = "all";

  bool push = true;
  bool inApp = true;
  bool sms = false;
  bool email = false;

  final List<String> blocks = ["A", "B", "C", "D"];

  final List<FlatModel> flats = [
    FlatModel(
        id: "A101",
        flatNumber: "A101",
        resident: "Mohan Kumar",
        block: "A"),
    FlatModel(
        id: "A102",
        flatNumber: "A102",
        resident: "Rajesh Sharma",
        block: "A"),
    FlatModel(
        id: "A105",
        flatNumber: "A105",
        resident: "Kumar Patel",
        block: "A"),
    FlatModel(
        id: "B201",
        flatNumber: "B201",
        resident: "Priya Singh",
        block: "B"),
    FlatModel(
        id: "B205",
        flatNumber: "B205",
        resident: "Amit Desai",
        block: "B"),
    FlatModel(
        id: "C101",
        flatNumber: "C101",
        resident: "Suresh Reddy",
        block: "C"),
    FlatModel(
        id: "C102",
        flatNumber: "C102",
        resident: "Neha Gupta",
        block: "C"),
    FlatModel(
        id: "D101",
        flatNumber: "D101",
        resident: "Vikram Rao",
        block: "D"),
  ];

  final List<ResidentModel> residents = [
    ResidentModel(id: "1", name: "Mohan Kumar", flat: "A101"),
    ResidentModel(id: "2", name: "Rajesh Sharma", flat: "A102"),
    ResidentModel(id: "3", name: "Kumar Patel", flat: "A105"),
    ResidentModel(id: "4", name: "Priya Singh", flat: "B201"),
    ResidentModel(id: "5", name: "Amit Desai", flat: "B205"),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<FlatModel> get filteredFlats {
    return flats.where((flat) {
      final search = _searchController.text.toLowerCase();

      final matchesSearch =
          flat.flatNumber.toLowerCase().contains(search) ||
              flat.resident.toLowerCase().contains(search);

      final matchesBlock =
          blockFilter == "all" || flat.block == blockFilter;

      return matchesSearch && matchesBlock;
    }).toList();
  }

  void toggleBlock(String block) {
    setState(() {
      if (selectedBlocks.contains(block)) {
        selectedBlocks.remove(block);
      } else {
        selectedBlocks.add(block);
      }
    });
  }

  void toggleFlat(String flatId) {
    setState(() {
      if (selectedFlats.contains(flatId)) {
        selectedFlats.remove(flatId);
      } else {
        selectedFlats.add(flatId);
      }
    });
  }

  void toggleResident(String id) {
    setState(() {
      if (selectedResidents.contains(id)) {
        selectedResidents.remove(id);
      } else {
        selectedResidents.add(id);
      }
    });
  }

  int getTotalRecipients() {
    if (targetAudience == "all") {
      return flats.length;
    }

    if (targetAudience == "blocks") {
      return flats
          .where((e) => selectedBlocks.contains(e.block))
          .length;
    }

    if (targetAudience == "flats") {
      return selectedFlats.length;
    }

    return selectedResidents.length;
  }

  void handlePreview() {
    final data = {
      "title": _titleController.text,
      "description": _descriptionController.text,
      "category": category,
      "priority": priority,
      "targetAudience": targetAudience,
      "selectedBlocks": selectedBlocks,
      "selectedFlats": selectedFlats,
      "selectedResidents": selectedResidents,
      "sendTiming": sendTiming,
      "scheduledDate": scheduledDate,
      "scheduledTime": scheduledTime,
      "deliveryChannels": {
        "push": push,
        "inApp": inApp,
        "sms": sms,
        "email": email,
      },
      "recipientCount": getTotalRecipients(),
    };

    Navigator.pushNamed(
      context,
      '/notice-preview',
      arguments: data,
    );
  }

  Future<void> selectDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        scheduledDate =
        "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        scheduledTime = picked.format(context);
      });
    }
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
          color: Color(0x11000000),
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
          padding: const EdgeInsets.only(bottom: 80),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                    24, 20, 24, 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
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
                      onTap: () => Navigator.pop(context),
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
                    const Text(
                      "Create Announcement",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Send notice to residents",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _titleCard(),
                    const SizedBox(height: 16),
                    _descriptionCard(),
                    const SizedBox(height: 16),
                    _categoryCard(),
                    const SizedBox(height: 16),
                    _priorityCard(),
                    const SizedBox(height: 16),
                    _targetAudienceCard(),

                    if (targetAudience == "blocks")
                      _blockSelectionCard(),

                    if (targetAudience == "flats")
                      _flatSelectionCard(),

                    if (targetAudience == "residents")
                      _residentSelectionCard(),

                    const SizedBox(height: 16),

                    _scheduleCard(),
                    const SizedBox(height: 16),
                    _deliveryChannelsCard(),
                    const SizedBox(height: 24),

                    ElevatedButton(
                      onPressed: handlePreview,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFF6C5CE7),
                        minimumSize:
                        const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Preview",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            child: const Text(
                                "Save Draft"),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFF6C5CE7),
                              ),
                            ),
                            child: const Text(
                              "Send",
                              style: TextStyle(
                                color:
                                Color(0xFF6C5CE7),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  Widget _titleCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _titleController,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Title *",
          hintText: "Enter announcement title",
        ),
      ),
    );
  }

  Widget _descriptionCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _descriptionController,
        maxLines: 5,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Description *",
          hintText: "Enter announcement details",
        ),
      ),
    );
  }

  Widget _categoryCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: DropdownButtonFormField<String>(
        value: category,
        decoration:
        const InputDecoration(labelText: "Category *"),
        items: const [
          DropdownMenuItem(
              value: "general",
              child: Text("General Notice")),
          DropdownMenuItem(
              value: "maintenance",
              child: Text("Maintenance")),
          DropdownMenuItem(
              value: "event",
              child: Text("Event")),
          DropdownMenuItem(
              value: "emergency",
              child: Text("Emergency")),
          DropdownMenuItem(
              value: "parking",
              child: Text("Parking")),
          DropdownMenuItem(
              value: "water",
              child: Text("Water Supply")),
          DropdownMenuItem(
              value: "security",
              child: Text("Security Alert")),
        ],
        onChanged: (value) {
          setState(() {
            category = value!;
          });
        },
      ),
    );
  }

  Widget _priorityCard() {
    return _radioSection(
      title: "Priority *",
      value: priority,
      items: const [
        RadioOption("normal", "Normal"),
        RadioOption("important", "Important"),
        RadioOption("critical", "Critical"),
      ],
      onChanged: (value) {
        setState(() {
          priority = value;
        });
      },
    );
  }

  Widget _targetAudienceCard() {
    return _radioSection(
      title: "Send To *",
      value: targetAudience,
      items: const [
        RadioOption("all", "Entire Apartment"),
        RadioOption("blocks", "Specific Blocks"),
        RadioOption("flats", "Selected Flats"),
        RadioOption("residents", "Specific Residents"),
      ],
      onChanged: (value) {
        setState(() {
          targetAudience = value;
        });
      },
    );
  }

  Widget _radioSection({
    required String title,
    required String value,
    required List<RadioOption> items,
    required Function(String) onChanged,
  }) {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 12),
          ...items.map(
                (item) => RadioListTile<String>(
              value: item.value,
              groupValue: value,
              onChanged: (v) =>
                  onChanged(v ?? item.value),
              title: Text(item.label),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blockSelectionCard() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Select Blocks *"),
          ),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: blocks.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.5,
            ),
            itemBuilder: (context, index) {
              final block = blocks[index];
              final selected =
              selectedBlocks.contains(block);

              return InkWell(
                onTap: () => toggleBlock(block),
                child: Container(
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFEEF2FF)
                        : const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF6C5CE7)
                          : const Color(0xFFE5E7EB),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selected,
                        onChanged: (_) =>
                            toggleBlock(block),
                      ),
                      Text("Block $block"),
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

  Widget _flatSelectionCard() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: "Search flat number",
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: blockFilter,
            items: [
              const DropdownMenuItem(
                value: "all",
                child: Text("All Blocks"),
              ),
              ...blocks.map(
                    (e) => DropdownMenuItem(
                  value: e,
                  child: Text("Block $e"),
                ),
              )
            ],
            onChanged: (value) {
              setState(() {
                blockFilter = value!;
              });
            },
          ),
          const SizedBox(height: 12),

          SizedBox(
            height: 320,
            child: ListView.builder(
              itemCount: filteredFlats.length,
              itemBuilder: (context, index) {
                final flat = filteredFlats[index];

                return CheckboxListTile(
                  value:
                  selectedFlats.contains(flat.id),
                  onChanged: (_) =>
                      toggleFlat(flat.id),
                  title: Text(flat.flatNumber),
                  subtitle: Text(flat.resident),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _residentSelectionCard() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 320,
        child: ListView.builder(
          itemCount: residents.length,
          itemBuilder: (context, index) {
            final resident = residents[index];

            return CheckboxListTile(
              value: selectedResidents
                  .contains(resident.id),
              onChanged: (_) =>
                  toggleResident(resident.id),
              title: Text(resident.name),
              subtitle: Text(resident.flat),
            );
          },
        ),
      ),
    );
  }

  Widget _scheduleCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          RadioListTile(
            value: "immediate",
            groupValue: sendTiming,
            onChanged: (value) {
              setState(() {
                sendTiming = value!;
              });
            },
            title: const Text("Send Immediately"),
          ),
          RadioListTile(
            value: "schedule",
            groupValue: sendTiming,
            onChanged: (value) {
              setState(() {
                sendTiming = value!;
              });
            },
            title: const Text("Schedule Later"),
          ),
          if (sendTiming == "schedule")
            Column(
              children: [
                ListTile(
                  leading: const Icon(
                      Icons.calendar_month),
                  title: Text(
                    scheduledDate.isEmpty
                        ? "Select Date"
                        : scheduledDate,
                  ),
                  onTap: selectDate,
                ),
                ListTile(
                  leading:
                  const Icon(Icons.access_time),
                  title: Text(
                    scheduledTime.isEmpty
                        ? "Select Time"
                        : scheduledTime,
                  ),
                  onTap: selectTime,
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _deliveryChannelsCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CheckboxListTile(
            value: push,
            onChanged: (v) =>
                setState(() => push = v!),
            title:
            const Text("Push Notification"),
          ),
          CheckboxListTile(
            value: inApp,
            onChanged: (v) =>
                setState(() => inApp = v!),
            title: const Text("In-App Notice"),
          ),
          CheckboxListTile(
            value: sms,
            onChanged: (v) =>
                setState(() => sms = v!),
            title: const Text("SMS"),
          ),
          CheckboxListTile(
            value: email,
            onChanged: (v) =>
                setState(() => email = v!),
            title: const Text("Email"),
          ),
        ],
      ),
    );
  }
}

class FlatModel {
  final String id;
  final String flatNumber;
  final String resident;
  final String block;

  FlatModel({
    required this.id,
    required this.flatNumber,
    required this.resident,
    required this.block,
  });
}

class ResidentModel {
  final String id;
  final String name;
  final String flat;

  ResidentModel({
    required this.id,
    required this.name,
    required this.flat,
  });
}

class RadioOption {
  final String value;
  final String label;

  const RadioOption(
      this.value,
      this.label,
      );
}