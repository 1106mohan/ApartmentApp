import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';

/// FileName: payment_verification_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Maintenance -> Payment Verification

class PaymentVerificationScreen extends StatefulWidget {
  const PaymentVerificationScreen({super.key});

  @override
  State<PaymentVerificationScreen> createState() => _PaymentVerificationScreenState();
}

class _PaymentVerificationScreenState extends State<PaymentVerificationScreen> {
  // Mock Data
  final List<PaymentRecord> _allPayments = [
    PaymentRecord(
      resident: "Mohan J",
      flat: "A101",
      amount: 2500,
      txnId: "TXN458923",
      date: "10-Jun-2025",
      status: "Pending Verification",
      hasReceipt: true,
    ),
    PaymentRecord(
      resident: "Rajesh",
      flat: "B205",
      amount: 3000,
      txnId: "TXN458924",
      date: "09-Jun-2025",
      status: "Verified",
      hasReceipt: true,
    ),
    PaymentRecord(
      resident: "Kumar",
      flat: "C302",
      amount: 2500,
      txnId: "TXN458925",
      date: "08-Jun-2025",
      status: "Rejected",
      hasReceipt: false,
    ),
    PaymentRecord(
      resident: "Sneha Verma",
      flat: "A104",
      amount: 4500,
      txnId: "TXN458926",
      date: "10-Jun-2025",
      status: "Pending Verification",
      hasReceipt: true,
    ),
    PaymentRecord(
      resident: "Amit Sharma",
      flat: "D101",
      amount: 2100,
      txnId: "TXN458927",
      date: "07-Jun-2025",
      status: "Verified",
      hasReceipt: true,
    ),
  ];

  // State
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  List<PaymentRecord> _filteredPayments = [];

  final List<String> _filters = ['All', 'Pending', 'Verified', 'Rejected', 'This Month'];

  // Stats
  final String _collectionThisMonth = "₹4,50,000";

  @override
  void initState() {
    super.initState();
    _filteredPayments = _allPayments;
    _searchController.addListener(_filterPayments);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterPayments() {
    setState(() {
      _filteredPayments = _allPayments.where((payment) {
        final matchesSearch = payment.resident.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            payment.flat.toLowerCase().contains(_searchController.text.toLowerCase());

        bool matchesFilter = true;
        if (_selectedFilter != 'All') {
          if (_selectedFilter == 'Pending') {
            matchesFilter = payment.status == 'Pending Verification';
          } else if (_selectedFilter == 'Verified') {
            matchesFilter = payment.status == 'Verified';
          } else if (_selectedFilter == 'Rejected') {
            matchesFilter = payment.status == 'Rejected';
          } else if (_selectedFilter == 'This Month') {
            // Mock logic for "This Month" check
            matchesFilter = payment.date.contains("Jun");
          }
        }
        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: _buildAppBar(),
      floatingActionButton: _buildFloatingActionButton(),
      body: Column(
        children: [
          // Header Analytics
          _buildHeaderAnalytics(),

          // Search & Filters
          _buildSearchAndFilters(),

          // Payment List
          Expanded(
            child: _filteredPayments.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
              itemCount: _filteredPayments.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: PaymentCard(
                    payment: _filteredPayments[index],
                    onTap: () => _showBottomSheet(context, _filteredPayments[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS ---

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Payment Verification",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          Text(
            "Review Resident Payments",
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF636E72),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(PhosphorIcons.magnifyingGlass, color: Color(0xFF6C5CE7)),
          onPressed: () {
            // Focus search field logic
          },
        ),
        IconButton(
          icon: const Icon(PhosphorIcons.funnel, color: Color(0xFF6C5CE7)),
          onPressed: () {
            // Show advanced filter dialog
          },
        ),
      ],
    );
  }

  Widget _buildHeaderAnalytics() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _StatCard(label: "Pending", value: "15", icon: PhosphorIcons.clock, color: const Color(0xFFFDCB6E))),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(label: "Verified", value: "180", icon: PhosphorIcons.checkCircle, color: const Color(0xFF00B894))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _StatCard(label: "Rejected", value: "5", icon: PhosphorIcons.xCircle, color: const Color(0xFFD63031))),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(label: "Collection", value: "4.5L", icon: PhosphorIcons.currencyInr, color: const Color(0xFF6C5CE7))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      color: const Color(0xFFF8F9FD),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search Resident / Flat Number",
                hintStyle: GoogleFonts.poppins(color: const Color(0xFFB2BEC3), fontSize: 14),
                border: InputBorder.none,
                prefixIcon: const Icon(PhosphorIcons.magnifyingGlass, color: Color(0xFF6C5CE7)),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Filter Chips
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: FilterChip(
                    label: Text(
                      filter,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : const Color(0xFF636E72),
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedFilter = filter;
                        _filterPayments();
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFF6C5CE7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected ? const Color(0xFF6C5CE7) : Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF6C5CE7).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              PhosphorIcons.receipt,
              size: 64,
              color: Color(0xFF6C5CE7),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No Payment Records Found",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Try adjusting your search or filter criteria.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF636E72),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        // Download Report Logic
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Downloading Verification Report...")),
        );
      },
      backgroundColor: const Color(0xFF6C5CE7),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      label: Row(
        children: [
          const Icon(PhosphorIcons.fileCsv, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(
            "Reports",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // --- BOTTOM SHEET ---
  void _showBottomSheet(BuildContext context, PaymentRecord payment) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),

            // Payment Preview in Sheet
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFF8F9FD),
                  child: Text(
                    payment.resident[0],
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF6C5CE7)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(payment.resident, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                      Text(payment.flat, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Text(
                  "₹${payment.amount}",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: const Color(0xFF2D3436)),
                ),
              ],
            ),

            const Divider(height: 32),

            _SheetItem(
              icon: PhosphorIcons.eye,
              title: "View Details",
              color: const Color(0xFF6C5CE7),
              onTap: () {},
            ),
            _SheetItem(
              icon: PhosphorIcons.checkCircle,
              title: "Approve Payment",
              color: const Color(0xFF00B894),
              onTap: () => _updateStatus(payment, "Verified"),
            ),
            _SheetItem(
              icon: PhosphorIcons.xCircle,
              title: "Reject Payment",
              color: const Color(0xFFD63031),
              onTap: () => _updateStatus(payment, "Rejected"),
            ),
            _SheetItem(
              icon: PhosphorIcons.downloadSimple,
              title: "Download Screenshot",
              color: const Color(0xFF0984E3),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  void _updateStatus(PaymentRecord payment, String newStatus) {
    setState(() {
      payment.status = newStatus;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Payment ${newStatus} Successfully"),
        backgroundColor: newStatus == "Verified" ? const Color(0xFF00B894) : const Color(0xFFD63031),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// --- DATA MODEL ---

class PaymentRecord {
  String resident;
  String flat;
  int amount;
  String txnId;
  String date;
  String status;
  bool hasReceipt;

  PaymentRecord({
    required this.resident,
    required this.flat,
    required this.amount,
    required this.txnId,
    required this.date,
    required this.status,
    required this.hasReceipt,
  });
}

// --- REUSABLE WIDGETS ---

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: const Color(0xFF636E72),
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

class PaymentCard extends StatelessWidget {
  final PaymentRecord payment;
  final VoidCallback onTap;

  const PaymentCard({
    super.key,
    required this.payment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color statusBg;

    if (payment.status == 'Pending Verification') {
      statusColor = const Color(0xFFFDCB6E);
      statusBg = const Color(0xFFFDCB6E).withOpacity(0.1);
    } else if (payment.status == 'Verified') {
      statusColor = const Color(0xFF00B894);
      statusBg = const Color(0xFF00B894).withOpacity(0.1);
    } else {
      statusColor = const Color(0xFFD63031);
      statusBg = const Color(0xFFD63031).withOpacity(0.1);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFF8F9FD),
                  child: Text(
                    payment.resident[0],
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF6C5CE7)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            payment.resident,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF2D3436),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              payment.status,
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(PhosphorIcons.house, size: 12, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            payment.flat,
                            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                          ),
                          const SizedBox(width: 16),
                          Icon(PhosphorIcons.calendar, size: 12, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            payment.date,
                            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Amount Paid",
                      style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF636E72)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "₹${payment.amount}",
                      style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF2D3436)),
                    ),
                  ],
                ),
                Text(
                  "ID: ${payment.txnId}",
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
            if (payment.hasReceipt) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FD),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(PhosphorIcons.image, size: 20, color: Color(0xFF6C5CE7)),
                    const SizedBox(width: 12),
                    Text(
                      "Screenshot Uploaded",
                      style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF2D3436)),
                    ),
                    const Spacer(),
                    Text(
                      "View",
                      style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF6C5CE7), fontWeight: FontWeight.w600),
                    )
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SheetItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _SheetItem({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(PhosphorIcons.caretRight, color: Colors.grey),
      onTap: onTap,
    );
  }
}