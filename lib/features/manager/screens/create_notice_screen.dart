import 'package:flutter/material.dart';

class CreateNoticeScreen extends StatefulWidget {
  const CreateNoticeScreen({super.key});

  @override
  State<CreateNoticeScreen> createState() => _CreateNoticeScreenState();
}

class _CreateNoticeScreenState extends State<CreateNoticeScreen> {
  final TextEditingController titleController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final TextEditingController searchController =
  TextEditingController();

  String targetAudience = "all";
  String priority = "normal";

  List<String> selectedBlocks = [];
  List<String> selectedFlats = [];

  String blockFilter = "all";

  final List<String> blocks = ["A", "B", "C", "D"];

  final List<FlatModel> flats = [
    FlatModel("A101", "A101", "Mohan Kumar", "A"),
    FlatModel("A102", "A102", "Rajesh Sharma", "A"),
    FlatModel("A103", "A103", "Kumar Patel", "A"),
    FlatModel("A201", "A201", "Priya Singh", "A"),
    FlatModel("A202", "A202", "Amit Desai", "A"),
    FlatModel("B101", "B101", "Suresh Reddy", "B"),
    FlatModel("B102", "B102", "Neha Gupta", "B"),
    FlatModel("B201", "B201", "Priya Jain", "B"),
    FlatModel("B202", "B202", "Arun Verma", "B"),
    FlatModel("C101", "C101", "Vikram Rao", "C"),
    FlatModel("C102", "C102", "Kavita Nair", "C"),
    FlatModel("C201", "C201", "Ravi Menon", "C"),
    FlatModel("D101", "D101", "Sanjay Shah", "D"),
    FlatModel("D102", "D102", "Anjali Iyer", "D"),
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.dispose();
  }

  List<FlatModel> get filteredFlats {
    return flats.where((flat) {
      final matchesSearch =
          flat.flatNumber.toLowerCase().contains(
            searchController.text.toLowerCase(),
          ) ||
              flat.resident.toLowerCase().contains(
                searchController.text.toLowerCase(),
              );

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

  int getTotalRecipients() {
    if (targetAudience == "all") {
      return flats.length;
    }

    if (targetAudience == "block") {
      return flats
          .where((f) => selectedBlocks.contains(f.block))
          .length;
    }

    return selectedFlats.length;
  }

  List<String> getCoveredBlocks() {
    if (targetAudience == "all") {
      return blocks;
    }

    if (targetAudience == "block") {
      return selectedBlocks;
    }

    final covered = flats
        .where((f) => selectedFlats.contains(f.id))
        .map((e) => e.block)
        .toSet()
        .toList();

    return covered;
  }

  void handlePublish() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Success"),
          content: Text(
            'Notice "${titleController.text}" published successfully!',
          ),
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
          color: Color(0x14000000),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final showSummary =
        (targetAudience == "block" &&
            selectedBlocks.isNotEmpty) ||
            (targetAudience == "flats" &&
                selectedFlats.isNotEmpty) ||
            targetAudience == "all";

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
                      "Create Notice",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Send notice to residents",
                      style: TextStyle(
                        color:
                        Colors.white.withOpacity(0.8),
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
                    _targetAudienceCard(),

                    if (targetAudience == "block")
                      _blockSelectionCard(),

                    if (targetAudience == "flats")
                      _flatSelectionCard(),

                    const SizedBox(height: 16),

                    _priorityCard(),

                    if (showSummary) ...[
                      const SizedBox(height: 16),
                      _recipientSummaryCard(),
                    ],

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style:
                            OutlinedButton.styleFrom(
                              minimumSize:
                              const Size.fromHeight(
                                  56),
                            ),
                            child:
                            const Text("Save Draft"),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: handlePublish,
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xFF6C5CE7),
                              minimumSize:
                              const Size.fromHeight(
                                  56),
                            ),
                            child: const Text(
                              "Publish Notice",
                              style: TextStyle(
                                color: Colors.white,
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
        controller: titleController,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Notice Title *",
          hintText: "Enter notice title",
        ),
      ),
    );
  }

  Widget _descriptionCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: descriptionController,
        maxLines: 6,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Notice Description *",
          hintText: "Enter notice details",
        ),
      ),
    );
  }

  Widget _targetAudienceCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text("Target Audience *"),
          const SizedBox(height: 12),
          ...[
            {"value": "all", "label": "All Residents"},
            {
              "value": "block",
              "label": "Specific Block"
            },
            {
              "value": "flats",
              "label": "Selected Flats"
            },
          ].map(
                (item) => RadioListTile<String>(
              value: item["value"]!,
              groupValue: targetAudience,
              title: Text(item["label"]!),
              onChanged: (value) {
                setState(() {
                  targetAudience = value!;
                });
              },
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
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text("Select Block *"),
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
              childAspectRatio: 2.2,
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
                      width: 2,
                      color: selected
                          ? const Color(0xFF6C5CE7)
                          : const Color(0xFFE5E7EB),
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

          if (selectedBlocks.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.people,
                    color: Color(0xFF6C5CE7),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${flats.where((f) => selectedBlocks.contains(f.block)).length} residents selected',
                    style: const TextStyle(
                      color: Color(0xFF6C5CE7),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
            controller: searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText:
              "Search flat number or resident",
            ),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: blockFilter,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem(
                value: "all",
                child: Text("All Blocks"),
              ),
              ...blocks.map(
                    (block) => DropdownMenuItem(
                  value: block,
                  child: Text("Block $block"),
                ),
              ),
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

                return Container(
                  margin:
                  const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: selectedFlats
                        .contains(flat.id)
                        ? const Color(0xFFEEF2FF)
                        : const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedFlats
                          .contains(flat.id)
                          ? const Color(
                          0xFF6C5CE7)
                          : const Color(
                          0xFFE5E7EB),
                    ),
                  ),
                  child: CheckboxListTile(
                    value: selectedFlats
                        .contains(flat.id),
                    onChanged: (_) =>
                        toggleFlat(flat.id),
                    title: Text(flat.flatNumber),
                    subtitle: Text(flat.resident),
                  ),
                );
              },
            ),
          ),

          if (selectedFlats.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.people,
                    color: Color(0xFF6C5CE7),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Selected Flats: ${selectedFlats.length}",
                    style: const TextStyle(
                      color: Color(0xFF6C5CE7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _priorityCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text("Priority *"),
          const SizedBox(height: 12),

          ...[
            {
              "value": "normal",
              "label": "Normal",
              "color": Color(0xFF6C5CE7)
            },
            {
              "value": "important",
              "label": "Important",
              "color": Color(0xFFF59E0B)
            },
            {
              "value": "emergency",
              "label": "Emergency",
              "color": Color(0xFFEF4444)
            },
          ].map(
                (item) => RadioListTile<String>(
              value: item["value"] as String,
              groupValue: priority,
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      item["label"] as String,
                    ),
                  ),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color:
                      item["color"] as Color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              onChanged: (value) {
                setState(() {
                  priority = value!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _recipientSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF5B4CD4),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x336C5CE7),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            "Recipients",
            style: TextStyle(
              color: Colors.white.withOpacity(.8),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${getTotalRecipients()} ${targetAudience == 'flats' ? 'Flats' : 'Residents'} Selected",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius:
              BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  "Blocks Covered",
                  style: TextStyle(
                    color:
                    Colors.white.withOpacity(.8),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  getCoveredBlocks().isNotEmpty
                      ? getCoveredBlocks().join(", ")
                      : "None",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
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

  FlatModel(
      this.id,
      this.flatNumber,
      this.resident,
      this.block,
      );
}