import 'package:flutter/material.dart';

class ParcelItem {
  final String id;
  final String resident;
  final String flat;
  final String partner;
  final String packageType;
  final String status;
  final String entryTime;

  const ParcelItem({
    required this.id,
    required this.resident,
    required this.flat,
    required this.partner,
    required this.packageType,
    required this.status,
    required this.entryTime,
  });
}

class ParcelListScreen extends StatefulWidget {
  const ParcelListScreen({super.key});

  @override
  State<ParcelListScreen> createState() => _ParcelListScreenState();
}

class _ParcelListScreenState extends State<ParcelListScreen> {
  final List<ParcelItem> parcels = const [
    ParcelItem(
      id: "P001",
      resident: "Rahul Sharma",
      flat: "A101",
      partner: "Amazon",
      packageType: "Electronics",
      status: "Pending",
      entryTime: "10:30 AM",
    ),
    ParcelItem(
      id: "P002",
      resident: "Priya Singh",
      flat: "B205",
      partner: "Flipkart",
      packageType: "Clothing",
      status: "Collected",
      entryTime: "11:15 AM",
    ),
    ParcelItem(
      id: "P003",
      resident: "Amit Kumar",
      flat: "C302",
      partner: "Swiggy Instamart",
      packageType: "Groceries",
      status: "Pending",
      entryTime: "12:05 PM",
    ),
  ];

  Color _statusColor(String status) {
    switch (status) {
      case "Collected":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case "Collected":
        return Colors.green.withOpacity(0.1);
      case "Pending":
        return Colors.orange.withOpacity(0.1);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C5CE7),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Parcel Register",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF6C5CE7),
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: 20,
            ),
            child: const Text(
              "Track all incoming parcels",
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search parcel, resident, flat...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: parcels.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final parcel = parcels[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/parcel-details',
                      arguments: parcel,
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x11000000),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: const Color(0xFF6C5CE7)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.inventory_2,
                                color: Color(0xFF6C5CE7),
                              ),
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    parcel.resident,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Flat ${parcel.flat}",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: _statusBg(parcel.status),
                                borderRadius:
                                BorderRadius.circular(20),
                              ),
                              child: Text(
                                parcel.status,
                                style: TextStyle(
                                  color: _statusColor(parcel.status),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        Row(
                          children: [
                            const Icon(
                              Icons.local_shipping,
                              size: 18,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(parcel.partner),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(
                              Icons.inventory,
                              size: 18,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(parcel.packageType),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 18,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(parcel.entryTime),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF6C5CE7),
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/new-delivery-entry',
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("New Parcel"),
      ),
    );
  }
}