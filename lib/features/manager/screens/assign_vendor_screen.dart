import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';

/// FileName: assign_vendor_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Assign Vendor

class AssignVendorScreen extends StatefulWidget {
  const AssignVendorScreen({super.key});

  @override
  State<AssignVendorScreen> createState() => _AssignVendorScreenState();
}

class _AssignVendorScreenState extends State<AssignVendorScreen> {
  // Mock Data
  final Map<String, dynamic> _taskData = {
    'id': 'CMP001',
    'type': 'Complaint',
    'resident': 'Mohan J',
    'flat': 'A101',
    'issue': 'Kitchen Leakage',
    'priority': 'High',
    'status': 'Open',
  };

  final List<Vendor> _allVendors = [
    Vendor(
      name: 'Ravi Plumbing Services',
      category: 'Plumber',
      rating: 4.8,
      jobs: 150,
      distance: '2 KM',
      isAvailable: true,
      avatar: 'https://i.pravatar.cc/150?u=vendor1',
    ),
    Vendor(
      name: 'Raj Plumbing',
      category: 'Plumber',
      rating: 4.5,
      jobs: 100,
      distance: '5 KM',
      isAvailable: true,
      avatar: 'https://i.pravatar.cc/150?u=vendor2',
    ),
    Vendor(
      name: 'QuickFix Experts',
      category: 'Plumber',
      rating: 4.2,
      jobs: 80,
      distance: '1.2 KM',
      isAvailable: false,
      avatar: 'https://i.pravatar.cc/150?u=vendor3',
    ),
  ];

  // State
  Vendor? _selectedVendor;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _costController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();
  String _selectedCategoryFilter = 'All';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  final List<String> _categories = ['All', 'Plumber', 'Electrician', 'Cleaner', 'Painter'];

  @override
  Widget build(BuildContext context) {
    // Filter vendors based on search and category
    List<Vendor> _filteredVendors = _allVendors.where((vendor) {
      final matchesSearch = vendor.name.toLowerCase().contains(_searchController.text.toLowerCase());
      final matchesCategory = _selectedCategoryFilter == 'All' || vendor.category == _selectedCategoryFilter;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120), // Bottom padding for buttons
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Task Information Card
              _buildTaskInfoCard(),
              const SizedBox(height: 24),

              // Search & Filter
              _buildSearchAndFilters(),
              const SizedBox(height: 20),

              // Available Vendors List
              Text(
                "Available Vendors",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2D3436),
                ),
              ),
              const SizedBox(height: 16),
              ..._filteredVendors.map((vendor) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: VendorCard(
                    vendor: vendor,
                    isSelected: _selectedVendor?.name == vendor.name,
                    onTap: () {
                      setState(() {
                        _selectedVendor = vendor;
                      });
                    },
                  ),
                );
              }).toList(),

              if (_selectedVendor != null) ...[
                const SizedBox(height: 24),
                _buildAssignmentDetails(),
                const SizedBox(height: 24),
                _buildSummaryCard(),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  // --- WIDGETS ---

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(PhosphorIcons.arrowLeft, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        "Assign Vendor",
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2D3436),
        ),
      ),
    );
  }

  Widget _buildTaskInfoCard() {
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _taskData['type'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6C5CE7),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFD63031).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _taskData['priority'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFD63031),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _InfoRow(label: "Complaint ID", value: _taskData['id']),
          const SizedBox(height: 12),
          _InfoRow(label: "Resident", value: _taskData['resident']),
          const SizedBox(height: 12),
          _InfoRow(label: "Flat", value: _taskData['flat']),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Issue", style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72))),
              const SizedBox(height: 4),
              Text(
                _taskData['issue'],
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF2D3436)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Bar
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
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
              hintText: "Search Vendor",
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
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategoryFilter == category;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: FilterChip(
                  label: Text(
                    category,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : const Color(0xFF636E72),
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      _selectedCategoryFilter = category;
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
    );
  }

  Widget _buildAssignmentDetails() {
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
          Text(
            "Assignment Details",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 20),

          // Selected Vendor Display
          Row(
            children: [
              CircleAvatar(backgroundImage: NetworkImage(_selectedVendor!.avatar), radius: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_selectedVendor!.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(_selectedVendor!.category, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),

          // Date Picker
          _buildDatePickerField(
            label: "Preferred Visit Date",
            date: _selectedDate,
            onTap: () => _pickDate(),
          ),
          const SizedBox(height: 16),

          // Time Picker
          _buildTimePickerField(
            label: "Preferred Visit Time",
            time: _selectedTime,
            onTap: () => _pickTime(),
          ),
          const SizedBox(height: 16),

          // Estimated Cost
          _buildInputField(
            label: "Estimated Cost",
            controller: _costController,
            hint: "₹ 0.00",
            icon: PhosphorIcons.currencyInr,
          ),
          const SizedBox(height: 16),

          // Special Instructions
          _buildInputField(
            label: "Special Instructions",
            controller: _instructionsController,
            hint: "Enter details...",
            icon: PhosphorIcons.textbox,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF6C5CE7),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Summary",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _SummaryRow(label: "Complaint", value: _taskData['issue']),
          const SizedBox(height: 12),
          _SummaryRow(label: "Resident", value: _taskData['resident']),
          const SizedBox(height: 12),
          _SummaryRow(label: "Flat No", value: _taskData['flat']),
          const SizedBox(height: 12),
          _SummaryRow(label: "Vendor", value: _selectedVendor?.name ?? 'Not Selected'),
          const SizedBox(height: 12),
          _SummaryRow(label: "Date", value: _selectedDate != null ? DateFormat('dd MMM yyyy').format(_selectedDate!) : 'Not Set'),
          const SizedBox(height: 12),
          _SummaryRow(label: "Time", value: _selectedTime != null ? _selectedTime!.format(context) : 'Not Set'),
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
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF6C5CE7)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF6C5CE7),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C5CE7), Color(0xFF8E7CF5)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C5CE7).withOpacity(0.4),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _selectedVendor != null ? _showSuccessDialog : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    "Assign Vendor",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- HELPERS & LOGIC ---

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF6C5CE7)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF6C5CE7)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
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
                    color: Color(0xFF00B894),
                    size: 48,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Vendor Assigned Successfully",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Notifications sent to Vendor, Resident & Manager.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF636E72),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      "Done",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FD),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
              hintStyle: GoogleFonts.poppins(color: const Color(0xFFB2BEC3), fontSize: 14),
              prefixIcon: Icon(icon, color: const Color(0xFF6C5CE7), size: 20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePickerField({
    required String label,
    DateTime? date,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FD),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              children: [
                const Icon(PhosphorIcons.calendarBlank, color: Color(0xFF6C5CE7), size: 20),
                const SizedBox(width: 12),
                Text(
                  date != null ? DateFormat('dd MMM yyyy').format(date) : "Select Date",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: date != null ? const Color(0xFF2D3436) : const Color(0xFFB2BEC3),
                  ),
                ),
                const Spacer(),
                const Icon(PhosphorIcons.caretDown, color: Color(0xFF636E72), size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimePickerField({
    required String label,
    TimeOfDay? time,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FD),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              children: [
                const Icon(PhosphorIcons.clock, color: const Color(0xFF6C5CE7), size: 20),
                const SizedBox(width: 12),
                Text(
                  time != null ? time.format(context) : "Select Time",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: time != null ? const Color(0xFF2D3436) : const Color(0xFFB2BEC3),
                  ),
                ),
                const Spacer(),
                const Icon(PhosphorIcons.caretDown, color: Color(0xFF636E72), size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// --- DATA MODEL ---
class Vendor {
  final String name;
  final String category;
  final double rating;
  final int jobs;
  final String distance;
  final bool isAvailable;
  final String avatar;

  Vendor({
    required this.name,
    required this.category,
    required this.rating,
    required this.jobs,
    required this.distance,
    required this.isAvailable,
    required this.avatar,
  });
}

// --- REUSABLE WIDGETS ---

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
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
}

class VendorCard extends StatelessWidget {
  final Vendor vendor;
  final bool isSelected;
  final VoidCallback onTap;

  const VendorCard({
    super.key,
    required this.vendor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF6C5CE7) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(vendor.avatar), radius: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendor.name,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    vendor.category,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: const Color(0xFF636E72),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(PhosphorIcons.star, size: 12, color: Color(0xFFFDCB6E)),
                      const SizedBox(width: 4),
                      Text(
                        vendor.rating.toString(),
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 12),
                      Icon(PhosphorIcons.briefcase, size: 12, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        "${vendor.jobs} Jobs",
                        style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 12),
                      Icon(PhosphorIcons.mapPin, size: 12, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        vendor.distance,
                        style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: vendor.isAvailable
                        ? const Color(0xFF00B894).withOpacity(0.1)
                        : const Color(0xFF636E72).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    vendor.isAvailable ? "Available" : "Busy",
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: vendor.isAvailable ? const Color(0xFF00B894) : const Color(0xFF636E72),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Icon(
                  isSelected ? PhosphorIcons.checkCircle : PhosphorIcons.circle,
                  color: isSelected ? const Color(0xFF6C5CE7) : Colors.grey[300],
                  size: 24,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: Colors.white70,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}