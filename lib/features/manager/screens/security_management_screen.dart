import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// FileName: security_management_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Security Management

// --- DATA MODEL ---
class SecurityStaff {
  final String name;
  final String id;
  final String mobile;
  final String email;
  final String shift;
  final String gate;
  final String status; // Active or Inactive
  final String avatar;
  final int visitorsToday;
  final int approvals;
  final String dateJoined;

  SecurityStaff({
    required this.name,
    required this.id,
    required this.mobile,
    required this.email,
    required this.shift,
    required this.gate,
    required this.status,
    required this.avatar,
    required this.visitorsToday,
    required this.approvals,
    required this.dateJoined,
  });
}

class SecurityManagementScreen extends StatefulWidget {
  const SecurityManagementScreen({super.key});

  @override
  State<SecurityManagementScreen> createState() => _SecurityManagementScreenState();
}

class _SecurityManagementScreenState extends State<SecurityManagementScreen> {
  // Mock Data
  final List<SecurityStaff> _allStaff = [
    SecurityStaff(
      name: 'Kumar',
      id: 'SEC001',
      mobile: '9876543210',
      email: 'kumar@apartment.com',
      shift: 'Morning',
      gate: 'Main Gate',
      status: 'Active',
      avatar: 'https://i.pravatar.cc/150?u=sec001',
      visitorsToday: 18,
      approvals: 12,
      dateJoined: '12 Jan 2023',
    ),
    SecurityStaff(
      name: 'Ramesh',
      id: 'SEC002',
      mobile: '9876543211',
      email: 'ramesh@apartment.com',
      shift: 'Night',
      gate: 'Parking Gate',
      status: 'Active',
      avatar: 'https://i.pravatar.cc/150?u=sec002',
      visitorsToday: 22,
      approvals: 18,
      dateJoined: '05 Feb 2023',
    ),
    SecurityStaff(
      name: 'Suresh',
      id: 'SEC003',
      mobile: '9876543212',
      email: 'suresh@apartment.com',
      shift: 'Morning',
      gate: 'North Gate',
      status: 'Inactive',
      avatar: 'https://i.pravatar.cc/150?u=sec003',
      visitorsToday: 0,
      approvals: 0,
      dateJoined: '10 Mar 2023',
    ),
    SecurityStaff(
      name: 'Vijay',
      id: 'SEC004',
      mobile: '9876543213',
      email: 'vijay@apartment.com',
      shift: 'Afternoon',
      gate: 'South Gate',
      status: 'Active',
      avatar: 'https://i.pravatar.cc/150?u=sec004',
      visitorsToday: 14,
      approvals: 8,
      dateJoined: '20 Apr 2023',
    ),
  ];

  // State
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  List<SecurityStaff> _filteredStaff = [];

  @override
  void initState() {
    super.initState();
    _filteredStaff = _allStaff;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _filteredStaff = _allStaff.where((staff) {
        final matchesSearch = staff.name.toLowerCase().contains(_searchController.text.toLowerCase()) ||
            staff.id.toLowerCase().contains(_searchController.text.toLowerCase());
        final matchesFilter = _selectedFilter == 'All' ||
            (_selectedFilter == 'Active' && staff.status == 'Active') ||
            (_selectedFilter == 'Inactive' && staff.status == 'Inactive') ||
            staff.shift.contains(_selectedFilter);
        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  void _filterStaff(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    _onSearchChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      floatingActionButton: _buildFloatingActionButton(),
      body: CustomScrollView(
        slivers: [
          // APP BAR
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(PhosphorIcons.arrowLeft, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Stack(
                  children: [
                    const Icon(PhosphorIcons.bell, color: Colors.black),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: Container(
                        height: 8,
                        width: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  ],
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _buildHeaderCard(),
              titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
              title: Text(
                "Security Management",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // SEARCH & FILTER SECTION
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSearchBar(),
                  const SizedBox(height: 16),
                  _buildFilterChips(),
                ],
              ),
            ),
          ),

          // LIST SECTION
          if (_filteredStaff.isEmpty)
            SliverFillRemaining(
              child: _buildEmptyState(),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: StaffCard(
                        staff: _filteredStaff[index],
                        onActionTap: (action) => _showBottomSheet(context, _filteredStaff[index], action),
                      ),
                    );
                  },
                  childCount: _filteredStaff.length,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF8E7CF5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 80, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Manage Security Staff",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatItem(label: "Total Staff", value: "12", icon: PhosphorIcons.usersThree),
              _StatItem(label: "Active", value: "10", icon: PhosphorIcons.checkCircle),
              _StatItem(label: "On Duty", value: "6", icon: PhosphorIcons.shieldCheck),
              _StatItem(label: "Visitors", value: "145", icon: PhosphorIcons.users),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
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
          hintText: "Search Security Staff",
          hintStyle: GoogleFonts.poppins(color: const Color(0xFFB2BEC3), fontSize: 14),
          border: InputBorder.none,
          prefixIcon: const Icon(PhosphorIcons.magnifyingGlass, color: Color(0xFF6C5CE7)),
          suffixIcon: IconButton(
            icon: const Icon(PhosphorIcons.slidersHorizontal, color: Color(0xFF6C5CE7)),
            onPressed: () {
              // Advanced Filter logic
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Active', 'Inactive', 'Morning', 'Afternoon', 'Night'];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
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
              onSelected: (_) => _filterStaff(filter),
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
            child: const Icon(PhosphorIcons.shieldWarning, size: 64, color: Color(0xFF6C5CE7)),
          ),
          const SizedBox(height: 24),
          Text(
            "No Security Staff Found",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Add new staff to manage your apartment security.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to Add Security
            },
            icon: const Icon(PhosphorIcons.plus),
            label: Text(
              "Add Security Staff",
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
        // Navigate to add_security_screen.dart
      },
      backgroundColor: const Color(0xFF6C5CE7),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      label: Row(
        children: [
          const Icon(PhosphorIcons.plus, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            "Add Security",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _showBottomSheet(BuildContext context, SecurityStaff staff, String action) {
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
            Row(
              children: [
                CircleAvatar(backgroundImage: NetworkImage(staff.avatar)),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(staff.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    Text(staff.id, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 24),
            _SheetItem(
              icon: PhosphorIcons.eye,
              title: "View Details",
              color: const Color(0xFF6C5CE7),
              onTap: () => _showDetailsDialog(context, staff),
            ),
            _SheetItem(
              icon: PhosphorIcons.pencilSimple,
              title: "Edit Security",
              color: const Color(0xFF0984E3),
              onTap: () {},
            ),
            _SheetItem(
              icon: PhosphorIcons.lockKey,
              title: "Reset Password",
              color: const Color(0xFFFDCB6E),
              onTap: () {},
            ),
            _SheetItem(
              icon: PhosphorIcons.prohibit,
              title: "Deactivate Security",
              color: const Color(0xFFD63031),
              onTap: () {},
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showDetailsDialog(BuildContext context, SecurityStaff staff) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(staff.avatar),
                ),
                const SizedBox(height: 16),
                Text(staff.name, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(staff.id, style: GoogleFonts.poppins(color: Colors.grey)),
                const SizedBox(height: 24),

                // Details Preview Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FD),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _DetailRow(icon: PhosphorIcons.phone, label: "Phone", value: staff.mobile),
                      const SizedBox(height: 12),
                      _DetailRow(icon: PhosphorIcons.envelope, label: "Email", value: staff.email),
                      const SizedBox(height: 12),
                      _DetailRow(icon: PhosphorIcons.clock, label: "Shift", value: staff.shift),
                      const SizedBox(height: 12),
                      _DetailRow(icon: PhosphorIcons.calendarCheck, label: "Joined", value: staff.dateJoined),
                      const SizedBox(height: 12),
                      _DetailRow(icon: PhosphorIcons.users, label: "Visitors Processed", value: staff.visitorsToday.toString()),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Analytics Section
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Analytics",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C5CE7).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            const Text("18m", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF6C5CE7))),
                            Text("Avg Response", style: GoogleFonts.poppins(fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00B894).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            const Text("4.8", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00B894))),
                            Text("Rating", style: GoogleFonts.poppins(fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C5CE7),
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("Close", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- REUSABLE COMPONENTS ---

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatItem({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class StaffCard extends StatelessWidget {
  final SecurityStaff staff;
  final Function(String) onActionTap;

  const StaffCard({
    super.key,
    required this.staff,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = staff.status == 'Active';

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(staff.avatar),
                radius: 24,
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
                          staff.name,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF2D3436),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isActive ? const Color(0xFF00B894).withOpacity(0.1) : const Color(0xFFD63031).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            staff.status.toUpperCase(),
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
                      staff.id,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xFF636E72),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),

          // Grid Info
          Row(
            children: [
              Expanded(
                child: _InfoTile(
                  icon: PhosphorIcons.clock,
                  label: "Shift",
                  value: staff.shift,
                  color: const Color(0xFF6C5CE7),
                ),
              ),
              Expanded(
                child: _InfoTile(
                  icon: PhosphorIcons.door,
                  label: "Gate",
                  value: staff.gate,
                  color: const Color(0xFF0984E3),
                ),
              ),
              Expanded(
                child: _InfoTile(
                  icon: PhosphorIcons.users,
                  label: "Visitors",
                  value: staff.visitorsToday.toString(),
                  color: const Color(0xFF00B894),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: "View Details",
                  icon: PhosphorIcons.eye,
                  color: const Color(0xFF6C5CE7),
                  onTap: () => onActionTap("View"),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ActionButton(
                  label: "Edit",
                  icon: PhosphorIcons.pencilSimple,
                  color: const Color(0xFF0984E3),
                  onTap: () => onActionTap("Edit"),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ActionButton(
                  label: "Menu",
                  icon: PhosphorIcons.dotsThreeVertical,
                  color: const Color(0xFF636E72),
                  onTap: () => onActionTap("Menu"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2D3436),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: const Color(0xFF636E72),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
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
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF6C5CE7)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72)),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}