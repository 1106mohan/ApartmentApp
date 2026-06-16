import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';

/// FileName: payment_details_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Maintenance -> Payment Details

class PaymentDetailsScreen extends StatefulWidget {
  const PaymentDetailsScreen({super.key});

  @override
  State<PaymentDetailsScreen> createState() => _PaymentDetailsScreenState();
}

class _PaymentDetailsScreenState extends State<PaymentDetailsScreen> {
  // Mock Data
  final Map<String, dynamic> _paymentData = {
    'resident': 'Mohan J',
    'flat': 'A101',
    'mobile': '9876543210',
    'email': 'mohan@example.com',
    'month': 'June 2025',
    'billAmount': 2500,
    'dueDate': '10-Jun-2025',
    'amountPaid': 2500,
    'txnId': 'TXN458923',
    'method': 'UPI',
    'payDate': '09-Jun-2025',
    'refNo': 'UPI789456',
    'status': 'Pending Verification',
    'screenshot': 'https://picsum.photos/seed/receipt/600/800',
  };

  // Checklist State
  final Map<String, bool> _checklist = {
    'Transaction ID Visible': true,
    'Amount Matches Bill': true,
    'Screenshot Clear': false,
    'Payment Date Valid': true,
    'Resident Details Match': true,
  };

  final TextEditingController _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: _buildAppBar(context),
      body: CustomScrollView(
        slivers: [
          // Header Status
          SliverToBoxAdapter(child: _buildStatusHeader()),

          // Content Cards
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildResidentCard(),
                const SizedBox(height: 20),
                _buildBillCard(),
                const SizedBox(height: 20),
                _buildPaymentInfoCard(),
                const SizedBox(height: 20),
                _buildScreenshotSection(),
                const SizedBox(height: 20),
                _buildVerificationChecklist(),
                const SizedBox(height: 20),
                _buildVerificationNotes(),
                const SizedBox(height: 20),
                _buildPaymentTimeline(),
                const SizedBox(height: 20),
                _buildSummarySection(),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  // --- APP BAR ---
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(PhosphorIcons.arrowLeft, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        "Payment Details",
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2D3436),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(PhosphorIcons.downloadSimple, color: Color(0xFF6C5CE7)),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(PhosphorIcons.shareNetwork, color: Color(0xFF6C5CE7)),
          onPressed: () {},
        ),
      ],
    );
  }

  // --- STATUS HEADER ---
  Widget _buildStatusHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFDCB6E).withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFFFDCB6E)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(PhosphorIcons.clock, color: Color(0xFFFDCB6E), size: 20),
              const SizedBox(width: 8),
              Text(
                _paymentData['status'],
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFFDCB6E),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- CARDS ---

  Widget _buildResidentCard() {
    return _buildCard(
      title: "Resident Information",
      icon: PhosphorIcons.user,
      child: Column(
        children: [
          _InfoRow(label: "Resident Name", value: _paymentData['resident']),
          const Divider(height: 24),
          _InfoRow(label: "Flat Number", value: _paymentData['flat']),
          const Divider(height: 24),
          _InfoRow(label: "Mobile Number", value: _paymentData['mobile']),
          const Divider(height: 24),
          _InfoRow(label: "Email", value: _paymentData['email']),
        ],
      ),
    );
  }

  Widget _buildBillCard() {
    return _buildCard(
      title: "Maintenance Bill",
      icon: PhosphorIcons.receipt,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Bill Month",
                style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72)),
              ),
              Text(
                _paymentData['month'],
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Bill Amount",
                style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72)),
              ),
              Text(
                "₹${_paymentData['billAmount']}",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF2D3436)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Due Date",
                style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72)),
              ),
              Text(
                _paymentData['dueDate'],
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfoCard() {
    return _buildCard(
      title: "Payment Information",
      icon: PhosphorIcons.currencyInr,
      child: Column(
        children: [
          _InfoRow(label: "Amount Paid", value: "₹${_paymentData['amountPaid']}"),
          const Divider(height: 24),
          _InfoRow(label: "Transaction ID", value: _paymentData['txnId']),
          const Divider(height: 24),
          _InfoRow(label: "Payment Method", value: _paymentData['method']),
          const Divider(height: 24),
          _InfoRow(label: "Payment Date", value: _paymentData['payDate']),
          const Divider(height: 24),
          _InfoRow(label: "Reference Number", value: _paymentData['refNo']),
        ],
      ),
    );
  }

  Widget _buildScreenshotSection() {
    return _buildCard(
      title: "Payment Screenshot",
      icon: PhosphorIcons.image,
      child: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(_paymentData['screenshot']),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      _CircleBtn(
                        icon: PhosphorIcons.arrowsOutSimple,
                        onTap: () {},
                      ),
                      const SizedBox(width: 8),
                      _CircleBtn(
                        icon: PhosphorIcons.downloadSimple,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Tap to Expand",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationChecklist() {
    return _buildCard(
      title: "Verification Checklist",
      icon: PhosphorIcons.checkSquareOffset,
      child: Column(
        children: _checklist.keys.map((key) {
          return CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              key,
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            value: _checklist[key],
            onChanged: (val) {
              setState(() {
                _checklist[key] = val!;
              });
            },
            activeColor: const Color(0xFF6C5CE7),
            controlAffinity: ListTileControlAffinity.leading,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildVerificationNotes() {
    return _buildCard(
      title: "Verification Notes",
      icon: PhosphorIcons.notepad,
      child: TextField(
        controller: _notesController,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: "Add verification notes...",
          hintStyle: GoogleFonts.poppins(color: const Color(0xFFB2BEC3)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          filled: true,
          fillColor: const Color(0xFFF8F9FD),
        ),
      ),
    );
  }

  Widget _buildPaymentTimeline() {
    return _buildCard(
      title: "Payment Timeline",
      icon: PhosphorIcons.clockCounterClockwise,
      child: Column(
        children: [
          _TimelineItem(title: "Bill Generated", date: "01-Jun-2025", isCompleted: true),
          _TimelineItem(title: "Resident Paid", date: "09-Jun-2025", isCompleted: true),
          _TimelineItem(title: "Screenshot Uploaded", date: "09-Jun-2025", isCompleted: true),
          _TimelineItem(title: "Manager Review", date: "Pending", isCompleted: false, isActive: true),
          _TimelineItem(title: "Verified", date: "Pending", isCompleted: false),
        ],
      ),
    );
  }

  Widget _buildSummarySection() {
    return _buildCard(
      title: "Summary",
      icon: PhosphorIcons.chartPie,
      child: Column(
        children: [
          _SummaryRow(label: "Bill Amount", value: "₹${_paymentData['billAmount']}"),
          const Divider(height: 24),
          _SummaryRow(label: "Paid Amount", value: "₹${_paymentData['amountPaid']}", color: const Color(0xFF00B894)),
          const Divider(height: 24),
          _SummaryRow(label: "Difference", value: "₹0", color: const Color(0xFF636E72)),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _showRejectionDialog(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFD63031)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  "Reject Payment",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFFD63031),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () => _showApprovalSuccessDialog(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  "Approve Payment",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- DIALOGS ---

  void _showRejectionDialog(BuildContext context) {
    String? selectedReason;
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Reject Payment", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Reason for Rejection",
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedReason,
                  hint: Text("Select Reason", style: GoogleFonts.poppins(fontSize: 14)),
                  items: const [
                    DropdownMenuItem(value: "Invalid Screenshot", child: Text("Invalid Screenshot")),
                    DropdownMenuItem(value: "Amount Mismatch", child: Text("Amount Mismatch")),
                    DropdownMenuItem(value: "Duplicate Submission", child: Text("Duplicate Submission")),
                    DropdownMenuItem(value: "Incorrect Payment", child: Text("Incorrect Payment")),
                    DropdownMenuItem(value: "Other", child: Text("Other")),
                  ],
                  onChanged: (val) {
                    setDialogState(() => selectedReason = val);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: reasonController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Add comments...",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // Go back to list
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Payment Rejected"), backgroundColor: Color(0xFFD63031)),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD63031)),
              child: const Text("Reject Payment"),
            ),
          ],
        ),
      ),
    );
  }

  void _showApprovalSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF00B894).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                PhosphorIcons.checkCircle,
                size: 48,
                color: Color(0xFF00B894),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Payment Verified Successfully",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              "Resident has been notified.",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Done", style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7))),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Logic to load next payment
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C5CE7)),
                    child: const Text("Next Payment"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildCard({required String title, required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFF6C5CE7), size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2D3436),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _InfoRow({required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: const Color(0xFF636E72),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF2D3436),
            ),
          ),
        ),
      ],
    );
  }

  Widget _CircleBtn({required IconData icon, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 20),
        onPressed: onTap,
      ),
    );
  }

  Widget _TimelineItem({required String title, required String date, required bool isCompleted, bool isActive = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              date,
              style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey),
            ),
          ),
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isCompleted ? const Color(0xFF00B894) : (isActive ? const Color(0xFF6C5CE7) : Colors.grey.shade300),
                  shape: BoxShape.circle,
                  border: isActive ? Border.all(color: Colors.white, width: 2) : null,
                ),
              ),
              if (!isCompleted || isActive)
                Expanded(
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade200,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                )
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: isCompleted ? FontWeight.w600 : FontWeight.w500,
                  color: isCompleted ? const Color(0xFF2D3436) : Colors.grey.shade400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _SummaryRow({required String label, required String value, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72)),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: color ?? const Color(0xFF2D3436),
          ),
        ),
      ],
    );
  }
}