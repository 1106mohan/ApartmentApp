import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// FileName: vendor_management_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Vendor Management

class VendorManagementScreen extends StatefulWidget {
  const VendorManagementScreen({super.key});

  @override
  State<VendorManagementScreen> createState() => _VendorManagementScreenState();
}

class _VendorManagementScreenState extends State<VendorManagementScreen> {
  // Mock Data
  final List<Vendor> _allVendors = [
    Vendor(
      name: "Ravi Plumbing Services",
      category: "Plumber",
      rating: 4.8,
      completedJobs: 150,
      phone: "9876543210",
      status: "Active",
      avatar: "https://i.pravatar.cc/150?u=vendor1",
    ),
    Vendor(
      name: "Raj Electricals",
      category: "Electrician",
      rating: 4.6,
      completedJobs: 120,
      phone: "9876543211",
      status: "Active",
      avatar: "https://i.pravatar.cc/150?u=vendor2",
    ),
    Vendor(
      name: "CleanPro Services",
      category: "Cleaner",
      rating: 4.9,
      completedJobs: 200,
      phone: "9876543212",
      status: "Active",
      avatar: "https://i.pravatar.cc/150?u=vendor3",
    ),
    Vendor(
      name: "FastFix Painters",
      category: "Painter",
      rating: 4.5,
      completedJobs: 85,
      phone: "9876543213",
      status: "Inactive",
      avatar: "https://i.pravatar.cc/150?u=vendor4",
    ),
    Vendor(
      name: "Sparkle Car Wash",
      category: "Car Wash",
      rating: 4.7,
      completedJobs: 300,
      phone: "9876543214",
      status: "Active",
      avatar: "https://i.pravatar.cc/150?u=vendor5",
    ),
    Vendor(
      name: "Green Thumb Gardening",
      category: "Gardening",
      rating: 4.8,
      completedJobs: 95,
      phone: "9876543215",
      status: "Active",
      avatar: "https://i.pravatar.cc/150?u=vendor6",
    ),
  ];

  // State
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<Vendor> _filteredVendors = [];

  final List<String> _categories = [
    'All',
    'Plumber',
    'Electrician',
    'Cleaner',
    'Painter',
    'Car Wash',
    'Gardening'
  ];

  @override
  void initState() {
    super.initState();
    _filteredVendors = _allVendors;
    _searchController.addListener(_filterVendors);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterVendors() {
    setState(() {
      _filteredVendors = _allVendors.where((vendor) {
        final matchesSearch = vendor.name.toLowerCase().contains(_searchController.text.toLowerCase());
        final matchesCategory = _selectedCategory == 'All' || vendor.category == _selectedCategory;
        return matchesSearch && matchesCategory;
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
          // Header Statistics
          _buildHeaderStats(),

          // Search & Filters
          _buildSearchAndFilters(),

          // Vendor List
          Expanded(
            child: _filteredVendors.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
              itemCount: _filteredVendors.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: VendorCard(
                    vendor: _filteredVendors[index],
                    onViewDetails: () => _showVendorDetails(_filteredVendors[index]),
                    onAssign: () => _assignVendor(_filteredVendors[index]),
                    onBlock: () => _blockVendor(_filteredVendors[index]),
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
      leading: IconButton(
        icon: const Icon(PhosphorIcons.arrowLeft, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Vendor Management",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          Text(
            "Manage Service Providers",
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
            // Focus search field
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

  Widget _buildHeaderStats() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: "Total Vendors",
                  value: "25",
                  icon: PhosphorIcons.usersThree,
                  color: const Color(0xFF6C5CE7),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: "Active",
                  value: "20",
                  icon: PhosphorIcons.checkCircle,
                  color: const Color(0xFF00B894),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: "Pending Requests",
                  value: "8",
                  icon: PhosphorIcons.clock,
                  color: const Color(0xFFFDCB6E),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: "Completed",
                  value: "320",
                  icon: PhosphorIcons.clipboardText,
                  color: const Color(0xFF0984E3),
                ),
              ),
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
                final isSelected = _selectedCategory == category;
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
                        _selectedCategory = category;
                        _filterVendors();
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
              PhosphorIcons.magnifyingGlass,
              size: 64,
              color: Color(0xFF6C5CE7),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No Vendors Found",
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
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // Logic to reset filters or add vendor
            },
            icon: const Icon(PhosphorIcons.plus),
            label: Text(
              "Add New Vendor",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C5CE7),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        // Navigate to Assign Vendor Screen
      },
      backgroundColor: const Color(0xFF6C5CE7),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      label: Row(
        children: [
          const Icon(PhosphorIcons.plus, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(
            "Assign Vendor",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // --- ACTIONS ---

  void _showVendorDetails(Vendor vendor) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(vendor.avatar), radius: 30),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vendor.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18)),
                      Text(vendor.category, style: GoogleFonts.poppins(color: Colors.grey)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: vendor.status == 'Active'
                        ? const Color(0xFF00B894).withOpacity(0.1)
                        : const Color(0xFFD63031).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    vendor.status.toUpperCase(),
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: vendor.status == 'Active' ? const Color(0xFF00B894) : const Color(0xFFD63031),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _DetailRow(icon: PhosphorIcons.star, label: "Rating", value: "${vendor.rating} / 5.0"),
            _DetailRow(icon: PhosphorIcons.checkSquareOffset, label: "Completed Jobs", value: "${vendor.completedJobs}"),
            _DetailRow(icon: PhosphorIcons.phone, label: "Phone", value: vendor.phone),

            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF6C5CE7)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text("Close", style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7), fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _assignVendor(vendor);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text("Assign Now", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _assignVendor(Vendor vendor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Assigned ${vendor.name} successfully!"),
        backgroundColor: const Color(0xFF00B894),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _blockVendor(Vendor vendor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Block Vendor", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Text("Are you sure you want to block ${vendor.name}?", style: GoogleFonts.poppins(color: Colors.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                // In a real app, update DB
                final idx = _allVendors.indexOf(vendor);
                _allVendors[idx] = Vendor(
                  name: vendor.name,
                  category: vendor.category,
                  rating: vendor.rating,
                  completedJobs: vendor.completedJobs,
                  phone: vendor.phone,
                  status: "Inactive", // Blocked
                  avatar: vendor.avatar,
                );
                _filterVendors();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Vendor Blocked"),
                  backgroundColor: Color(0xFFD63031),
                ),
              );
            },
            child: const Text("Block", style: TextStyle(color: Color(0xFFD63031), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// --- DATA MODEL ---

class Vendor {
  final String name;
  final String category;
  final double rating;
  final int completedJobs;
  final String phone;
  final String status;
  final String avatar;

  Vendor({
    required this.name,
    required this.category,
    required this.rating,
    required this.completedJobs,
    required this.phone,
    required this.status,
    required this.avatar,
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

class VendorCard extends StatelessWidget {
  final Vendor vendor;
  final VoidCallback onViewDetails;
  final VoidCallback onAssign;
  final VoidCallback onBlock;

  const VendorCard({
    super.key,
    required this.vendor,
    required this.onViewDetails,
    required this.onAssign,
    required this.onBlock,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = vendor.status == 'Active';

    return Container(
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
                backgroundImage: NetworkImage(vendor.avatar),
                radius: 28,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            vendor.name,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF2D3436),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF00B894).withOpacity(0.1)
                                : const Color(0xFFD63031).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            vendor.status.toUpperCase(),
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: isActive ? const Color(0xFF00B894) : const Color(0xFFD63031),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      vendor.category,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: const Color(0xFF636E72),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              _InfoChip(icon: PhosphorIcons.star, label: "${vendor.rating} Rating"),
              const SizedBox(width: 12),
              _InfoChip(icon: PhosphorIcons.checkSquareOffset, label: "${vendor.completedJobs} Jobs"),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  children: [
                    const Icon(PhosphorIcons.phone, size: 16, color: Color(0xFF636E72)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        vendor.phone,
                        style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onViewDetails,
                  icon: const Icon(PhosphorIcons.eye, size: 16),
                  label: const Text("Details"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF6C5CE7),
                    side: const BorderSide(color: Color(0xFF6C5CE7)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: onAssign,
                  icon: const Icon(PhosphorIcons.userPlus, size: 16),
                  label: const Text("Assign"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C5CE7),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: onBlock,
                icon: const Icon(PhosphorIcons.prohibit, color: Color(0xFFD63031)),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFFD63031).withOpacity(0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: const Color(0xFF6C5CE7)),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: const Color(0xFF2D3436)),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6C5CE7), size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF636E72)),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF2D3436)),
          ),
        ],
      ),
    );
  }
}