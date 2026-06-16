import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// FileName: vendor_details_screen.dart
/// Application: ApartmentHub
/// Module: Manager -> Vendor Management

class VendorDetailsScreen extends StatefulWidget {
  const VendorDetailsScreen({super.key});

  @override
  State<VendorDetailsScreen> createState() => _VendorDetailsScreenState();
}

class _VendorDetailsScreenState extends State<VendorDetailsScreen> {
  // Mock Data
  final Map<String, dynamic> _vendorData = {
    'name': 'Ravi Plumbing Services',
    'category': 'Plumber',
    'rating': 4.8,
    'status': 'Active',
    'phone': '9876543210',
    'email': 'contact@raviplumbing.com',
    'address': '123, Industrial Area, Phase 2',
    'logo': 'https://picsum.photos/seed/plumbing/200/200',
    'gst': '27ABCDE1234F1Z5',
    'reg': 'REG-2023-889',
    'experience': '5 Years',
  };

  final List<String> _services = [
    'Plumbing',
    'Leak Repair',
    'Pipe Installation',
    'Water Tank Cleaning',
    'Emergency Service'
  ];

  final List<Map<String, String>> _recentJobs = [
    {'job': 'Kitchen Leakage', 'location': 'Flat A101', 'date': 'Today, 10:00 AM', 'status': 'Completed'},
    {'job': 'Pipe Replacement', 'location': 'Flat B202', 'date': 'Yesterday, 02:30 PM', 'status': 'Completed'},
    {'job': 'Water Tank Cleaning', 'location': 'Flat C305', 'date': '12 Oct, 09:00 AM', 'status': 'Completed'},
  ];

  final List<Map<String, dynamic>> _reviews = [
    {'name': 'Amit Sharma', 'rating': 5.0, 'comment': 'Very quick and professional service.', 'date': '2 days ago'},
    {'name': 'Sneha Verma', 'rating': 4.5, 'comment': 'Good work, but arrived a bit late.', 'date': '1 week ago'},
  ];

  final List<Map<String, String>> _documents = [
    {'title': 'Vendor License', 'type': 'PDF', 'size': '1.2 MB'},
    {'title': 'GST Certificate', 'type': 'PDF', 'size': '0.8 MB'},
    {'title': 'Insurance Document', 'type': 'PDF', 'size': '2.4 MB'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: _buildAppBar(context),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildProfileHeader()),
          SliverToBoxAdapter(child: _buildStatsSection()),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildBusinessInfoCard(),
                const SizedBox(height: 20),
                _buildServicesCard(),
                const SizedBox(height: 20),
                _buildPerformanceCard(),
                const SizedBox(height: 20),
                _buildRecentJobsSection(),
                const SizedBox(height: 20),
                _buildDocumentsSection(),
                const SizedBox(height: 20),
                _buildReviewsSection(),
                const SizedBox(height: 100), // Space for bottom buttons
              ]),
            ),
          )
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
        "Vendor Details",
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
            _handleMenuAction(value);
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'assign', child: Text("Assign Vendor")),
            const PopupMenuItem(value: 'edit', child: Text("Edit Vendor")),
            const PopupMenuItem(value: 'block', child: Text("Block Vendor")),
            const PopupMenuItem(value: 'delete', child: Text("Delete Vendor", style: TextStyle(color: Colors.red))),
          ],
        ),
      ],
    );
  }

  // --- PROFILE HEADER ---
  Widget _buildProfileHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                )
              ],
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(_vendorData['logo']),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _vendorData['name'],
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2D3436),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C5CE7).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _vendorData['category'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6C5CE7),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B894).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(PhosphorIcons.star, size: 12, color: Color(0xFF00B894)),
                    const SizedBox(width: 4),
                    Text(
                      "${_vendorData['rating']}",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF00B894),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(PhosphorIcons.phone, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                _vendorData['phone'],
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
              ),
              const SizedBox(width: 20),
              Icon(PhosphorIcons.envelope, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                _vendorData['email'],
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _vendorData['address'],
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // --- STATS SECTION ---
  Widget _buildStatsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          Expanded(child: _StatCard(label: "Completed Jobs", value: "150", icon: PhosphorIcons.checkCircle, color: const Color(0xFF00B894))),
          const SizedBox(width: 12),
          Expanded(child: _StatCard(label: "Active Jobs", value: "12", icon: PhosphorIcons.timer, color: const Color(0xFF0984E3))),
          const SizedBox(width: 12),
          Expanded(child: _StatCard(label: "Pending", value: "5", icon: PhosphorIcons.clock, color: const Color(0xFFFDCB6E))),
          const SizedBox(width: 12),
          Expanded(child: _StatCard(label: "Rating", value: "${_vendorData['rating']}", icon: PhosphorIcons.star, color: const Color(0xFF6C5CE7))),
        ],
      ),
    );
  }

  // --- CARDS ---

  Widget _buildBusinessInfoCard() {
    return _buildSectionCard(
      title: "Business Information",
      icon: PhosphorIcons.briefcase,
      child: Column(
        children: [
          _InfoRow(label: "Business Name", value: _vendorData['name']),
          const Divider(height: 24),
          _InfoRow(label: "Service Category", value: _vendorData['category']),
          const Divider(height: 24),
          _InfoRow(label: "GST Number", value: _vendorData['gst']),
          const Divider(height: 24),
          _InfoRow(label: "Registration Number", value: _vendorData['reg']),
          const Divider(height: 24),
          _InfoRow(label: "Years of Experience", value: _vendorData['experience']),
          const Divider(height: 24),
          _InfoRow(label: "Business Address", value: _vendorData['address'], maxLines: 2),
        ],
      ),
    );
  }

  Widget _buildServicesCard() {
    return _buildSectionCard(
      title: "Services Offered",
      icon: PhosphorIcons.wrench,
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: _services.map((service) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF6C5CE7).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.2)),
            ),
            child: Text(
              service,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: const Color(0xFF6C5CE7),
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPerformanceCard() {
    return _buildSectionCard(
      title: "Performance Metrics",
      icon: PhosphorIcons.chartBar,
      child: Column(
        children: [
          _PerformanceRow(label: "Jobs Completed", value: "150", color: const Color(0xFF00B894), percentage: 0.9),
          _PerformanceRow(label: "Acceptance Rate", value: "95%", color: const Color(0xFF6C5CE7), percentage: 0.95),
          _PerformanceRow(label: "Response Time", value: "< 15m", color: const Color(0xFFFDCB6E), percentage: 0.8),
          _PerformanceRow(label: "Customer Satisfaction", value: "4.8/5", color: const Color(0xFF0984E3), percentage: 0.96),
        ],
      ),
    );
  }

  Widget _buildRecentJobsSection() {
    return _buildSectionCard(
      title: "Recent Jobs",
      icon: PhosphorIcons.clockCounterClockwise,
      child: Column(
        children: List.generate(_recentJobs.length, (index) {
          final job = _recentJobs[index];
          return _TimelineItem(
            jobTitle: job['job']!,
            location: job['location']!,
            time: job['date']!,
            isLast: index == _recentJobs.length - 1,
          );
        }),
      ),
    );
  }

  Widget _buildDocumentsSection() {
    return _buildSectionCard(
      title: "Documents",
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
                    child: Text("View", style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7), fontWeight: FontWeight.w600, fontSize: 12)),
                  ),
                  IconButton(
                    icon: const Icon(PhosphorIcons.downloadSimple, color: Color(0xFF636E72), size: 20),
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

  Widget _buildReviewsSection() {
    return _buildSectionCard(
      title: "Resident Reviews",
      icon: PhosphorIcons.star,
      child: Column(
        children: _reviews.map((review) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: const Color(0xFFDFE6E9),
                          child: Text(review['name'][0], style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.grey)),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(review['name'], style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13)),
                            Text(review['date'], style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(PhosphorIcons.star, color: Color(0xFFFDCB6E), size: 14),
                        const SizedBox(width: 4),
                        Text(review['rating'].toString(), style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FD),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    review['comment'],
                    style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF2D3436)),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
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
                icon: const Icon(PhosphorIcons.phone, size: 18),
                label: const Text("Contact"),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF6C5CE7)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Assign Logic
                },
                icon: const Icon(PhosphorIcons.userPlus, size: 18),
                label: const Text("Assign Vendor"),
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

  // --- ACTIONS ---

  void _handleMenuAction(String action) {
    switch (action) {
      case 'assign':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Opening Assign Vendor...")),
        );
        break;
      case 'edit':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Opening Edit Form...")),
        );
        break;
      case 'block':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Block Vendor"),
            content: const Text("Are you sure you want to block this vendor?"),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vendor Blocked")));
                },
                child: const Text("Block", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
        break;
      case 'delete':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Delete Vendor"),
            content: const Text("This action cannot be undone. Continue?"),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context); // Go back to list
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vendor Deleted")));
                },
                child: const Text("Delete", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
        break;
    }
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
          width: 140,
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

  Widget _PerformanceRow({required String label, required String value, required Color color, required double percentage}) {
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
              value: percentage,
              backgroundColor: const Color(0xFFDFE6E9),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _TimelineItem({required String jobTitle, required String location, required String time, required bool isLast}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              time.split(',')[0], // Just time for simplicity
              style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF636E72)),
            ),
          ),
          Container(
            width: 20,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Color(0xFF6C5CE7),
                    shape: BoxShape.circle,
                  ),
                ),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(jobTitle, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF2D3436))),
                  const SizedBox(height: 2),
                  Text(location, style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF636E72))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- EXTERNAL HELPER ---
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
              fontSize: 20,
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