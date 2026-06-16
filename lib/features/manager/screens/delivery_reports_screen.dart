import 'package:flutter/material.dart';

class DeliveryReportsScreen extends StatefulWidget {
  const DeliveryReportsScreen({super.key});

  @override
  State<DeliveryReportsScreen> createState() =>
      _DeliveryReportsScreenState();
}

class _DeliveryReportsScreenState
    extends State<DeliveryReportsScreen> {
  String activeFilter = "all";

  final List<DeliveryItem> deliveryData = [
    DeliveryItem(
      id: 1,
      flatNumber: "A101",
      residentName: "Mohan Kumar",
      deliveryStatus: "delivered",
      readStatus: "read",
      timestamp: "Today, 10:35 AM",
      readTime: "Today, 11:00 AM",
    ),
    DeliveryItem(
      id: 2,
      flatNumber: "A102",
      residentName: "Rajesh Sharma",
      deliveryStatus: "delivered",
      readStatus: "read",
      timestamp: "Today, 10:35 AM",
      readTime: "Today, 2:15 PM",
    ),
    DeliveryItem(
      id: 3,
      flatNumber: "A103",
      residentName: "Kumar Patel",
      deliveryStatus: "delivered",
      readStatus: "unread",
      timestamp: "Today, 10:35 AM",
    ),
    DeliveryItem(
      id: 4,
      flatNumber: "B201",
      residentName: "Priya Singh",
      deliveryStatus: "delivered",
      readStatus: "read",
      timestamp: "Today, 10:35 AM",
      readTime: "Today, 12:30 PM",
    ),
    DeliveryItem(
      id: 5,
      flatNumber: "B202",
      residentName: "Amit Desai",
      deliveryStatus: "delivered",
      readStatus: "unread",
      timestamp: "Today, 10:35 AM",
    ),
    DeliveryItem(
      id: 6,
      flatNumber: "C101",
      residentName: "Suresh Reddy",
      deliveryStatus: "delivered",
      readStatus: "read",
      timestamp: "Today, 10:36 AM",
      readTime: "Today, 1:45 PM",
    ),
    DeliveryItem(
      id: 7,
      flatNumber: "C102",
      residentName: "Neha Gupta",
      deliveryStatus: "failed",
      readStatus: "unread",
      timestamp: "Today, 10:36 AM",
    ),
    DeliveryItem(
      id: 8,
      flatNumber: "D101",
      residentName: "Vikram Rao",
      deliveryStatus: "delivered",
      readStatus: "unread",
      timestamp: "Today, 10:36 AM",
    ),
  ];

  List<DeliveryItem> get filteredData {
    return deliveryData.where((item) {
      if (activeFilter == "all") return true;
      if (activeFilter == "read") {
        return item.readStatus == "read";
      }
      if (activeFilter == "unread") {
        return item.readStatus == "unread";
      }
      if (activeFilter == "failed") {
        return item.deliveryStatus == "failed";
      }
      return true;
    }).toList();
  }

  int get totalSent => deliveryData.length;

  int get delivered =>
      deliveryData
          .where(
            (e) => e.deliveryStatus == "delivered",
      )
          .length;

  int get read =>
      deliveryData
          .where(
            (e) => e.readStatus == "read",
      )
          .length;

  int get unread =>
      deliveryData
          .where(
            (e) => e.readStatus == "unread",
      )
          .length;

  void handleDownloadReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Downloading delivery report...",
        ),
      ),
    );
  }

  Widget getDeliveryIcon(String status) {
    switch (status) {
      case "delivered":
        return const Icon(
          Icons.check_circle,
          color: Color(0xFF10B981),
          size: 22,
        );

      case "failed":
        return const Icon(
          Icons.cancel,
          color: Color(0xFFEF4444),
          size: 22,
        );

      default:
        return const Icon(
          Icons.schedule,
          color: Color(0xFFF59E0B),
          size: 22,
        );
    }
  }

  Widget getReadIcon(String status) {
    if (status == "read") {
      return const Icon(
        Icons.visibility,
        size: 18,
        color: Color(0xFF6C5CE7),
      );
    }

    return const Icon(
      Icons.visibility_off,
      size: 18,
      color: Color(0xFF9CA3AF),
    );
  }

  String getNoticeTitle() {
    final args =
        ModalRoute.of(context)?.settings.arguments;

    if (args is Map &&
        args.containsKey('title')) {
      return args['title'].toString();
    }

    return "Water Shutdown Notice";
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
              Transform.translate(
                offset: const Offset(0, -16),
                child: Column(
                  children: [
                    _buildStatistics(),
                    _buildFilters(),
                    _buildDeliveryCards(),
                    _buildDownloadButton(),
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
            "Delivery Reports",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            getNoticeTitle(),
            style: const TextStyle(
              color: Colors.white70,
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
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: _statItem(
                totalSent.toString(),
                "Sent",
                const Color(0xFFF8F9FD),
                const Color(0xFF1F2937),
                const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _statItem(
                delivered.toString(),
                "Delivered",
                const Color(0xFFD1FAE5),
                const Color(0xFF10B981),
                const Color(0xFF065F46),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _statItem(
                read.toString(),
                "Read",
                const Color(0xFFEEF2FF),
                const Color(0xFF6C5CE7),
                const Color(0xFF5B21B6),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _statItem(
                unread.toString(),
                "Unread",
                const Color(0xFFFEF3C7),
                const Color(0xFFF59E0B),
                const Color(0xFF92400E),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem(
      String value,
      String label,
      Color bg,
      Color valueColor,
      Color labelColor,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius:
        BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: labelColor,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final filters = [
      {"value": "all", "label": "All"},
      {"value": "read", "label": "Read"},
      {"value": "unread", "label": "Unread"},
      {"value": "failed", "label": "Failed"},
    ];

    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filters.map((filter) {
            final selected =
                activeFilter ==
                    filter["value"];

            return Padding(
              padding:
              const EdgeInsets.only(
                right: 8,
              ),
              child: InkWell(
                onTap: () {
                  setState(() {
                    activeFilter =
                    filter["value"]!;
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
                        0xFFE5E7EB,
                      ),
                    ),
                    boxShadow: selected
                        ? const [
                      BoxShadow(
                        color: Color(
                            0x336C5CE7),
                        blurRadius: 10,
                      ),
                    ]
                        : null,
                  ),
                  child: Text(
                    filter["label"]!,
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

  Widget _buildDeliveryCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: Column(
        children: filteredData.map((item) {
          return Container(
            margin: const EdgeInsets.only(
              bottom: 12,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE5E7EB),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                getDeliveryIcon(
                  item.deliveryStatus,
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      Row(
                        children: [
                          Text(
                            item.flatNumber,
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
                              width: 8),
                          getReadIcon(
                            item.readStatus,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.residentName,
                        style:
                        const TextStyle(
                          color: Color(
                              0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Delivered: ${item.timestamp}",
                        style:
                        const TextStyle(
                          color: Color(
                              0xFF9CA3AF),
                          fontSize: 12,
                        ),
                      ),
                      if (item.readTime !=
                          null)
                        Padding(
                          padding:
                          const EdgeInsets
                              .only(
                            top: 2,
                          ),
                          child: Text(
                            "Read: ${item.readTime}",
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                _statusBadge(item),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _statusBadge(
      DeliveryItem item) {
    Color bg;
    Color textColor;
    String label;

    if (item.readStatus == "read") {
      bg = const Color(0xFFEEF2FF);
      textColor = const Color(0xFF6C5CE7);
      label = "Read";
    } else if (item.deliveryStatus ==
        "failed") {
      bg = const Color(0xFFFEE2E2);
      textColor = const Color(0xFF991B1B);
      label = "Failed";
    } else {
      bg = const Color(0xFFFEF3C7);
      textColor = const Color(0xFF92400E);
      label = "Unread";
    }

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius:
        BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildDownloadButton() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed:
          handleDownloadReport,
          icon: const Icon(
            Icons.download,
            color: Color(0xFF6C5CE7),
          ),
          label: const Text(
            "Download Report",
            style: TextStyle(
              color: Color(0xFF6C5CE7),
            ),
          ),
          style:
          OutlinedButton.styleFrom(
            minimumSize:
            const Size.fromHeight(
              56,
            ),
            side: const BorderSide(
              color: Color(0xFF6C5CE7),
              width: 2,
            ),
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DeliveryItem {
  final int id;
  final String flatNumber;
  final String residentName;
  final String deliveryStatus;
  final String readStatus;
  final String timestamp;
  final String? readTime;

  DeliveryItem({
    required this.id,
    required this.flatNumber,
    required this.residentName,
    required this.deliveryStatus,
    required this.readStatus,
    required this.timestamp,
    this.readTime,
  });
}