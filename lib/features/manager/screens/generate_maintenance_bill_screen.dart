import 'package:flutter/material.dart';

class GenerateMaintenanceBillScreen extends StatefulWidget {
  const GenerateMaintenanceBillScreen({super.key});

  @override
  State<GenerateMaintenanceBillScreen> createState() =>
      _GenerateMaintenanceBillScreenState();
}

class _GenerateMaintenanceBillScreenState
    extends State<GenerateMaintenanceBillScreen> {
  final TextEditingController yearController =
  TextEditingController(text: "2024");

  final TextEditingController amountController =
  TextEditingController(text: "5000");

  String month = "June";
  String dueDate = "2024-06-20";
  String applyTo = "all";

  final List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  @override
  void dispose() {
    yearController.dispose();
    amountController.dispose();
    super.dispose();
  }

  Future<void> selectDueDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(dueDate) ??
          DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      setState(() {
        dueDate =
        "${selected.year}-${selected.month.toString().padLeft(2, '0')}-${selected.day.toString().padLeft(2, '0')}";
      });
    }
  }

  void handleGenerate() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Success"),
          content: Text(
            "Maintenance bills generated for $month ${yearController.text}",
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
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 80),
          child: Column(
            children: [
              _buildHeader(),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _buildMonthCard(),
                    const SizedBox(height: 16),

                    _buildYearCard(),
                    const SizedBox(height: 16),

                    _buildAmountCard(),
                    const SizedBox(height: 16),

                    _buildDueDateCard(),
                    const SizedBox(height: 16),

                    _buildApplyToCard(),
                    const SizedBox(height: 24),

                    _buildButtons(),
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
          const Text(
            "Generate Maintenance Bill",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Create monthly maintenance bills",
            style: TextStyle(
              color:
              Colors.white.withOpacity(.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: DropdownButtonFormField<String>(
        value: month,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Month *",
        ),
        items: months
            .map(
              (m) => DropdownMenuItem(
            value: m,
            child: Text(m),
          ),
        )
            .toList(),
        onChanged: (value) {
          setState(() {
            month = value!;
          });
        },
      ),
    );
  }

  Widget _buildYearCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: yearController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Year *",
        ),
      ),
    );
  }

  Widget _buildAmountCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: amountController,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          border: InputBorder.none,
          labelText: "Amount (₹) *",
          prefixIcon: Icon(
            Icons.currency_rupee,
            color: Color(0xFF9CA3AF),
          ),
        ),
      ),
    );
  }

  Widget _buildDueDateCard() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: InkWell(
        onTap: selectDueDate,
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month,
              color: Color(0xFF9CA3AF),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Due Date *",
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dueDate,
                    style: const TextStyle(
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplyToCard() {
    final options = [
      {
        "value": "all",
        "label": "All Flats",
      },
      {
        "value": "block",
        "label": "Selected Block",
      },
      {
        "value": "flats",
        "label": "Selected Flats",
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
            "Apply To *",
            style: TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 12),

          ...options.map(
                (option) => RadioListTile<String>(
              value: option["value"]!,
              groupValue: applyTo,
              activeColor:
              const Color(0xFF6C5CE7),
              title: Text(
                option["label"]!,
              ),
              onChanged: (value) {
                setState(() {
                  applyTo = value!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    "Preview Bills clicked",
                  ),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              minimumSize:
              const Size.fromHeight(56),
              side: const BorderSide(
                color: Color(0xFFE5E7EB),
                width: 2,
              ),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              "Preview Bills",
              style: TextStyle(
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: handleGenerate,
            style: ElevatedButton.styleFrom(
              backgroundColor:
              const Color(0xFF6C5CE7),
              elevation: 8,
              minimumSize:
              const Size.fromHeight(56),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              "Generate Bills",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}