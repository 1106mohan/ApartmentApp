import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';

/// FileName: security_details_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Security Management -> Security Details

class SecurityDetailsScreen extends StatefulWidget {
  const SecurityDetailsScreen({super.key});

  @override
  State<SecurityDetailsScreen> createState() => _SecurityDetailsScreenState();
}

class _SecurityDetailsScreenState extends State<SecurityDetailsScreen> {
  // Mock Data
  final Map<String, dynamic> _staffData = {
    'name': 'Kumar',
    'id': 'SEC001',
    'role': 'Security Guard',
    'status': 'Active',
    'mobile': '9876543210',
    'email': 'kumar@greenvalley.com',
    'avatar': 'https://i.pravatar.cc/150?u=sec001',
    'shift': 'Morning Shift',
    'gate': 'Main Gate',
    'joiningDate': '01-Jan-2022',
    'type': 'Full Time',
    'manager': 'Ramesh',
    'dob': '15-Aug-1990',
    'gender': 'Male',
    'address': '123, Green Valley Residency, Staff Quarter',
    'yearsOfService': 3,
    'lastLogin': 'Today 09:10 AM',
    'emergencyName': 'Raju Kumar',
    'emergencyRelation': 'Brother',
    'emergencyPhone': '9876543211',
  };

  final List<Map<String, dynamic>> _activities = [
    {
      'time': '08:30 AM',
      'action': 'Approved Visitor Entry',
      'icon': PhosphorIcons.checkCircle,
    },
    {
      'time': '10:15 AM',
      'action': 'Processed Delivery Visitor',
      'icon': PhosphorIcons.package,
    },
    {
      'time': '12:45 PM',
      'action': 'Marked Visitor Exit',
      'icon': PhosphorIcons.signOut,
    },
  ];

  // Documents Data
  final List<Map<String, String>> _documents = [
    {'title': 'ID Proof', 'type': 'PDF', 'size': '2.4 MB'},
    {'title': 'Security License', 'type': 'PDF', 'size': '1.1 MB'},
    {'title': 'Employment Agreement', 'type': 'PDF', 'size': '3.5 MB'},
  ];

  bool _isActive = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: _buildAppBar(context),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildProfileHeader()),
          SliverToBoxAdapter(child: _buildSummaryStats()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildPersonalInfoCard(),
                const SizedBox(height: 20),
                _buildWorkInfoCard(),
                const SizedBox(height: 20),
                _buildPerformanceCard(),
                const SizedBox(height: 20),
                _buildRecentActivitySection(),
                const SizedBox(height: 20),
                _buildVisitorAnalytics(),
                const SizedBox(height: 20),
                _buildDocumentsSection(),
                const SizedBox(height: 20),
                _buildEmergencyContactCard(),
                const SizedBox(height: 20),
                _buildAccountSettingsCard(),
                const SizedBox(height: 100), // Bottom padding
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
        "Security Details",
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2D3436),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(PhosphorIcons.pencilSimple, color: Color(0xFF6C5CE7)),
          onPressed: () {},
        ),
        PopupMenuButton<String>(
          icon: const Icon(PhosphorIcons.dotsThreeVertical, color: Colors.black),
          onSelected: (value) {
            if (value == 'deactivate') {
              setState(() => _isActive = !_isActive);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text("Edit Security")),
            const PopupMenuItem(value: 'reset', child: Text("Reset Password")),
            const PopupMenuItem(value: 'deactivate', child: Text("Deactivate Security")),
            const PopupMenuItem(value: 'delete', child: Text("Delete Security")),
          ],
        ),
      ],
    );
  }

  // --- PROFILE HEADER ---
  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(_staffData['avatar']),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF00B894),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(PhosphorIcons.check, color: Colors.white, size: 14),
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _staffData['name'],
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "${_staffData['id']} • ${_staffData['role']}",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF00B894).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _staffData['status'].toUpperCase(),
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF00B894),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(PhosphorIcons.phone, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                _staffData['mobile'],
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
              ),
              const SizedBox(width: 20),
              Icon(PhosphorIcons.envelope, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                _staffData['email'],
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- SUMMARY STATS ---
  Widget _buildSummaryStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          Expanded(child: _SummaryCard(label: "Visitors Today", value: "18", icon: PhosphorIcons.users, color: const Color(0xFF6C5CE7))),
          const SizedBox(width: 12),
          Expanded(child: _SummaryCard(label: "This Week", value: "124", icon: PhosphorIcons.calendar, color: const Color(0xFF0984E3))),
          const SizedBox(width: 12),
          Expanded(child: _SummaryCard(label: "Approvals", value: "86", icon: PhosphorIcons.checkCircle, color: const Color(0xFF00B894))),
          const SizedBox(width: 12),
          Expanded(child: _SummaryCard(label: "Service", value: "3 Yrs", icon: PhosphorIcons.medal, color: const Color(0xFFFDCB6E))),
        ],
      ),
    );
  }

  // --- CARDS ---

  Widget _buildPersonalInfoCard() {
    return _buildSectionCard(
      title: "Personal Information",
      icon: PhosphorIcons.user,
      child: Column(
        children: [
          _InfoRow(label: "Full Name", value: _staffData['name']),
          const Divider(height: 24),
          _InfoRow(label: "Employee ID", value: _staffData['id']),
          const Divider(height: 24),
          _InfoRow(label: "Mobile Number", value: _staffData['mobile']),
          const Divider(height: 24),
          _InfoRow(label: "Email Address", value: _staffData['email']),
          const Divider(height: 24),
          _InfoRow(label: "Date of Birth", value: _staffData['dob']),
          const Divider(height: 24),
          _InfoRow(label: "Gender", value: _staffData['gender']),
          const Divider(height: 24),
          _InfoRow(label: "Address", value: _staffData['address'], maxLines: 2),
        ],
      ),
    );
  }

  Widget _buildWorkInfoCard() {
    return _buildSectionCard(
      title: "Work Information",
      icon: PhosphorIcons.briefcase,
      child: Column(
        children: [
          _InfoRow(label: "Role", value: _staffData['role']),
          const Divider(height: 24),
          _InfoRow(label: "Shift", value: _staffData['shift']),
          const Divider(height: 24),
          _InfoRow(label: "Assigned Gate", value: _staffData['gate']),
          const Divider(height: 24),
          _InfoRow(label: "Joining Date", value: _staffData['joiningDate']),
          const Divider(height: 24),
          _InfoRow(label: "Employment Type", value: _staffData['type']),
          const Divider(height: 24),
          _InfoRow(label: "Reporting Manager", value: _staffData['manager']),
        ],
      ),
    );
  }

  Widget _buildPerformanceCard() {
    return _buildSectionCard(
      title: "Performance Metrics",
      icon: PhosphorIcons.chartBar,
      child: Column(
        children: [
          _PerformanceRow(label: "Visitors Handled Today", value: "18", color: const Color(0xFF6C5CE7)),
          _PerformanceRow(label: "Visitors Handled This Week", value: "124", color: const Color(0xFF0984E3)),
          _PerformanceRow(label: "Visitors Handled This Month", value: "450", color: const Color(0xFF00B894)),
          _PerformanceRow(label: "Average Approval Time", value: "2m 30s", color: const Color(0xFFFDCB6E)),
          _PerformanceRow(label: "Attendance Percentage", value: "98%", color: const Color(0xFF6C5CE7)),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          // Performance Score Indicator
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Performance Score",
                      style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72)),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 0.85,
                        backgroundColor: const Color(0xFFDFE6E9),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00B894)),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Text(
                "85%",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF00B894)),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivitySection() {
    return _buildSectionCard(
      title: "Recent Activity",
      icon: PhosphorIcons.clockCounterClockwise,
      child: Column(
        children: List.generate(_activities.length, (index) {
          final activity = _activities[index];
          return _TimelineItem(
            time: activity['time']!,
            action: activity['action']!,
            iconData: activity['icon']!,
            isLast: index == _activities.length - 1,
          );
        }),
      ),
    );
  }

  Widget _buildVisitorAnalytics() {
    return _buildSectionCard(
      title: "Visitor Statistics",
      icon: PhosphorIcons.chartLineUp,
      child: Column(
        children: [
          _AnalyticsCard(title: "Today's Visitors", count: "18", trend: "+2", isPositive: true),
          const SizedBox(height: 12),
          _AnalyticsCard(title: "Weekly Visitors", count: "124", trend: "+12", isPositive: true),
          const SizedBox(height: 12),
          _AnalyticsCard(title: "Monthly Visitors", count: "450", trend: "-5", isPositive: false),
          const SizedBox(height: 12),
          // Peak Hours Visualization
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FD),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Peak Hours", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) {
                    final height = [0.3, 0.5, 0.8, 0.4, 0.6, 0.3][index];
                    return Column(
                      children: [
                        Container(
                          width: 8,
                          height: 60 * height,
                          decoration: BoxDecoration(
                            color: index == 2 ? const Color(0xFF6C5CE7) : const Color(0xFFDFE6E9),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${8 + index * 2}",
                          style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
                        )
                      ],
                    );
                  }),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDocumentsSection() {
    return _buildSectionCard(
      title: "Uploaded Documents",
      icon: PhosphorIcons.files,
      child: Column(
        children: _documents.map((doc) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FD),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C5CE7).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(PhosphorIcons.filePdf, color: Color(0xFF6C5CE7)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doc['title']!, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                        Text("${doc['type']} • ${doc['size']}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("View", style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7), fontWeight: FontWeight.w600)),
                  ),
                  IconButton(
                    icon: const Icon(PhosphorIcons.downloadSimple, color: Color(0xFF636E72)),
                    onPressed: () {},
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmergencyContactCard() {
    return _buildSectionCard(
      title: "Emergency Contact",
      icon: PhosphorIcons.firstAid,
      child: Column(
        children: [
          _InfoRow(label: "Contact Name", value: _staffData['emergencyName']),
          const Divider(height: 24),
          _InfoRow(label: "Relationship", value: _staffData['emergencyRelation']),
          const Divider(height: 24),
          _InfoRow(label: "Mobile Number", value: _staffData['emergencyPhone']),
        ],
      ),
    );
  }

  Widget _buildAccountSettingsCard() {
    return _buildSectionCard(
      title: "Account Settings",
      icon: PhosphorIcons.gear,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Status", style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72))),
                  const SizedBox(height: 4),
                  Text(_isActive ? "Active" : "Inactive", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                ],
              ),
              Switch(
                value: _isActive,
                onChanged: (val) => setState(() => _isActive = val),
                activeColor: const Color(0xFF6C5CE7),
              ),
            ],
          ),
          const Divider(height: 24),
          _InfoRow(label: "Last Login", value: _staffData['lastLogin']),
          const Divider(height: 24),
          _InfoRow(label: "Device", value: "Android (Samsung S21)"),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(PhosphorIcons.lockKey, size: 18),
                  label: const Text("Reset Password"),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF6C5CE7)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => setState(() => _isActive = !_isActive),
                  icon: Icon(_isActive ? PhosphorIcons.prohibit : PhosphorIcons.checkCircle, size: 18),
                  label: Text(_isActive ? "Deactivate" : "Activate"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isActive ? const Color(0xFFD63031) : const Color(0xFF00B894),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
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
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(PhosphorIcons.pencilSimple, size: 18),
                label: const Text("Edit Profile"),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF6C5CE7)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(PhosphorIcons.lockKeyOpen, size: 18),
                label: const Text("Reset Password"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildSectionCard({required String title, required IconData icon, required Widget child}) {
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

  Widget _InfoRow({required String label, required String value, int maxLines = 1}) {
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
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _PerformanceRow({required String label, required String value, required Color color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF636E72))),
              Text(value, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: color)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.7, // Mock value
              backgroundColor: const Color(0xFFDFE6E9),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _TimelineItem({required String time, required String action, required IconData iconData, required bool isLast}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50,
            child: Text(
              time,
              style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72)),
            ),
          ),
          Container(
            width: 20,
            child: Column(
              children: [
                Icon(iconData, size: 16, color: const Color(0xFF6C5CE7)),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: const Color(0xFFDFE6E9),
                    ),
                  )
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                action,
                style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF2D3436)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _AnalyticsCard({required String title, required String count, required String trend, required bool isPositive}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF636E72))),
              const SizedBox(height: 4),
              Text(count, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF2D3436))),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isPositive ? const Color(0xFF00B894).withOpacity(0.1) : const Color(0xFFD63031).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(isPositive ? PhosphorIcons.trendUp : PhosphorIcons.trendDown, size: 12, color: isPositive ? const Color(0xFF00B894) : const Color(0xFFD63031)),
                const SizedBox(width: 4),
                Text(trend, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: isPositive ? const Color(0xFF00B894) : const Color(0xFFD63031))),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// --- EXTERNAL HELPER ---
class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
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
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 12),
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
              fontSize: 10,
              color: const Color(0xFF636E72),
            ),
          ),
        ],
      ),
    );
  }
}