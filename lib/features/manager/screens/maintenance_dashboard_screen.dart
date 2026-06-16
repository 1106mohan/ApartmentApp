import 'package:flutter/material.dart';

class MaintenanceDashboardScreen extends StatefulWidget {
  const MaintenanceDashboardScreen({super.key});

  @override
  State<MaintenanceDashboardScreen> createState() =>
      _MaintenanceDashboardScreenState();
}

class _MaintenanceDashboardScreenState
    extends State<MaintenanceDashboardScreen> {
  String filterStatus = "all";

  final List<MaintenanceStat> stats = [
    MaintenanceStat(
      label: "Total Collection",
      value: "₹9,00,000",
      icon: Icons.currency_rupee,
      color: Color(0xFF6C5CE7),
    ),
    MaintenanceStat(
      label: "Collected",
      value: "₹7,50,000",
      icon: Icons.check_circle,
      color: Color(0xFF10B981),
    ),
    MaintenanceStat(
      label: "Pending",
      value: "₹1,20,000",
      icon: Icons.access_time,
      color: Color(0xFFF59E0B),
    ),
    MaintenanceStat(
      label: "Overdue",
      value: "₹30,000",
      icon: Icons.warning_amber_rounded,
      color: Color(0xFFEF4444),
    ),
  ];

  final List<MaintenanceBill> bills = [
    MaintenanceBill(
      flat: "A101",
      owner: "Mohan Kumar",
      amount: "₹5,000",
      month: "June 2024",
      status: "paid",
      paidOn: "Jun 5, 2024",
    ),
    MaintenanceBill(
      flat: "A102",
      owner: "Priya Sharma",
      amount: "₹5,000",
      month: "June 2024",
      status: "pending",
      dueDate: "Jun 20, 2024",
    ),
    MaintenanceBill(
      flat: "B101",
      owner: "Rajesh Patel",
      amount: "₹5,000",
      month: "June 2024",
      status: "overdue",
      dueDate: "Jun 15, 2024",
    ),
  ];

  List<MaintenanceBill> get filteredBills {
    if (filterStatus == "all") {
      return bills;
    }

    return bills
        .where((bill) => bill.status == filterStatus)
        .toList();
  }

  BadgeStyle getStatusBadge(String status) {
    switch (status) {
      case "paid":
        return BadgeStyle(
          backgroundColor: const Color(0xFFD1FAE5),
          textColor: const Color(0xFF065F46),
        );

      case "pending":
        return BadgeStyle(
          backgroundColor: const Color(0xFFFEF3C7),
          textColor: const Color(0xFF92400E),
        );

      case "overdue":
        return BadgeStyle(
          backgroundColor: const Color(0xFFFEE2E2),
          textColor: const Color(0xFF991B1B),
        );

      default:
        return BadgeStyle(
          backgroundColor: const Color(0xFFF3F4F6),
          textColor: const Color(0xFF6B7280),
        );
    }
  }

  String capitalize(String value) {
    return value[0].toUpperCase() + value.substring(1);
  }

  void exportReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Exporting maintenance report..."),
      ),
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14000000),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
      border: Border.all(
        color: const Color(0xFFE5E7EB),
      ),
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

              Transform.translate(
                offset: const Offset(0, -16),
                child: Column(
                  children: [
                    _buildStatistics(),
                    _buildActionButtons(),
                    _buildFilters(),
                    _buildBillsList(),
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
        32,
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
            "Maintenance",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Track and manage maintenance bills",
            style: TextStyle(
              color: Colors.white.withOpacity(.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics:
        const NeverScrollableScrollPhysics(),
        itemCount: stats.length,
        padding: EdgeInsets.zero,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemBuilder: (context, index) {
          final stat = stats[index];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Icon(
                  stat.icon,
                  color: stat.color,
                  size: 24,
                ),
                const SizedBox(height: 10),
                Text(
                  stat.label,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stat.value,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        24,
        20,
        24,
        20,
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/generate-maintenance-bill',
                );
              },
              icon: const Icon(
                Icons.description,
                color: Colors.white,
              ),
              label: const Text(
                "Generate Bill",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFF6C5CE7),
                minimumSize:
                const Size.fromHeight(56),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: exportReport,
              icon: const Icon(
                Icons.download,
                color: Color(0xFF6C5CE7),
              ),
              label: const Text(
                "Export Report",
                style: TextStyle(
                  color: Color(0xFF6C5CE7),
                ),
              ),
              style:
              OutlinedButton.styleFrom(
                minimumSize:
                const Size.fromHeight(56),
                side: const BorderSide(
                  color:
                  Color(0xFF6C5CE7),
                  width: 2,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final filters = [
      "all",
      "paid",
      "pending",
      "overdue",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filters.map((status) {
            final selected =
                filterStatus == status;

            return Padding(
              padding:
              const EdgeInsets.only(
                right: 8,
              ),
              child: InkWell(
                onTap: () {
                  setState(() {
                    filterStatus = status;
                  });
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(
                        0xFF6C5CE7)
                        : Colors.white,
                    borderRadius:
                    BorderRadius.circular(
                        12),
                    border: selected
                        ? null
                        : Border.all(
                      color: const Color(
                          0xFFE5E7EB),
                    ),
                  ),
                  child: Text(
                    capitalize(status),
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(
                          0xFF6B7280),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBillsList() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: filteredBills.map((bill) {
          final badge =
          getStatusBadge(bill.status);

          return Padding(
            padding:
            const EdgeInsets.only(
              bottom: 12,
            ),
            child: InkWell(
              onTap: () {
                if (bill.status ==
                    "pending") {
                  Navigator.pushNamed(
                    context,
                    '/payment-verification',
                    arguments: bill,
                  );
                }
              },
              borderRadius:
              BorderRadius.circular(
                  16),
              child: Container(
                padding:
                const EdgeInsets.all(
                    16),
                decoration:
                cardDecoration(),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                "Flat ${bill.flat}",
                                style:
                                const TextStyle(
                                  color: Color(
                                      0xFF1F2937),
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),
                              const SizedBox(
                                  height: 4),
                              Text(
                                bill.owner,
                                style:
                                const TextStyle(
                                  color: Color(
                                      0xFF6B7280),
                                  fontSize:
                                  13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration:
                          BoxDecoration(
                            color: badge
                                .backgroundColor,
                            borderRadius:
                            BorderRadius
                                .circular(
                                8),
                          ),
                          child: Text(
                            capitalize(
                                bill.status),
                            style:
                            TextStyle(
                              color: badge
                                  .textColor,
                              fontSize: 11,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                bill.month,
                                style:
                                const TextStyle(
                                  color: Color(
                                      0xFF6B7280),
                                  fontSize:
                                  12,
                                ),
                              ),
                              const SizedBox(
                                  height: 4),
                              Text(
                                bill.amount,
                                style:
                                const TextStyle(
                                  color: Color(
                                      0xFF6C5CE7),
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                  fontSize:
                                  18,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          bill.status ==
                              "paid"
                              ? "Paid: ${bill.paidOn}"
                              : "Due: ${bill.dueDate}",
                          style:
                          const TextStyle(
                            color: Color(
                                0xFF6B7280),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class MaintenanceStat {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  MaintenanceStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class MaintenanceBill {
  final String flat;
  final String owner;
  final String amount;
  final String month;
  final String status;
  final String? paidOn;
  final String? dueDate;

  MaintenanceBill({
    required this.flat,
    required this.owner,
    required this.amount,
    required this.month,
    required this.status,
    this.paidOn,
    this.dueDate,
  });
}

class BadgeStyle {
  final Color backgroundColor;
  final Color textColor;

  BadgeStyle({
    required this.backgroundColor,
    required this.textColor,
  });
}