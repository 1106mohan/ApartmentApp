import 'package:flutter/material.dart';

class FlatManagementScreen extends StatefulWidget {
  const FlatManagementScreen({super.key});

  @override
  State<FlatManagementScreen> createState() => _FlatManagementScreenState();
}

class _FlatManagementScreenState extends State<FlatManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _filterStatus = "all";
  String _selectedBlock = "All"; // This would typically come from arguments, defaulting to "All"

  // Mock Data
  final List<Map<String, dynamic>> _flats = [
    {
      "number": "A101",
      "owner": "Mohan Kumar",
      "status": "occupied",
      "block": "A",
      "floor": 1,
    },
    {
      "number": "A102",
      "status": "vacant",
      "block": "A",
      "floor": 1,
    },
    {
      "number": "A201",
      "owner": "Priya Sharma",
      "status": "occupied",
      "block": "A",
      "floor": 2,
    },
    {
      "number": "B101",
      "status": "vacant",
      "block": "B",
      "floor": 1,
    },
    {
      "number": "B102",
      "owner": "Rajesh Patel",
      "status": "occupied",
      "block": "B",
      "floor": 1,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateTo(String screenName, [Map<String, dynamic>? data]) {
    String routeName = '/';

    switch (screenName) {
      case "flat-details":
        routeName = '/flat-details';
        break;
      case "generate-flats":
        routeName = '/generate-flats';
        break;
      default:
        return;
    }

    // Pass data via arguments if needed
    Navigator.pushNamed(context, routeName, arguments: data);
  }

  // Get filtered flats based on search and status
  List<Map<String, dynamic>> get _filteredFlats {
    return _flats.where((flat) {
      final matchesSearch = flat['number'].toString().toLowerCase().contains(_searchController.text.toLowerCase());
      final matchesStatus = _filterStatus == "all" || flat['status'] == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(),
                _buildSearch(),
                _buildFilters(),
                _buildFlatsList(),
                const SizedBox(height: 100), // Bottom padding for FAB
              ],
            ),
          ),
          _buildFloatingActionButton(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6C5CE7), Color(0xFF5B4CD4)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Row(
              children: [
                const Icon(Icons.arrow_back_ios, color: Color(0xCCFFFFFF), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Back',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Flat Management',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Manage all flats and residents',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Transform.translate(
      offset: const Offset(0, -12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              const Icon(Icons.search, color: Color(0xFF9CA3AF), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search flat number...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                  ),
                  style: const TextStyle(color: Color(0xFF1F2937)),
                  onChanged: (value) {
                    setState(() {}); // Trigger rebuild for filtering
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    final filters = ["all", "occupied", "vacant"];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: filters.map((status) {
            final isSelected = _filterStatus == status;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _filterStatus = status;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF6C5CE7) : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? Colors.transparent : const Color(0xFFE5E7EB),
                    ),
                  ),
                  child: Text(
                    status.capitalize(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : const Color(0xFF6B7280),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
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

  Widget _buildFlatsList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: _filteredFlats.map((flat) {
          final isOccupied = flat['status'] == "occupied";

          return GestureDetector(
            onTap: () => _navigateTo("flat-details", flat),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status Icon Box
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: isOccupied ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isOccupied ? Icons.home : Icons.door_front_door_outlined,
                      color: isOccupied ? const Color(0xFF10B981) : const Color(0xFFF59E0B),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Row (Number + Badge)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              flat['number'],
                              style: const TextStyle(
                                color: Color(0xFF1F2937),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: isOccupied ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                flat['status'].toString().capitalize(),
                                style: TextStyle(
                                  color: isOccupied ? const Color(0xFF065F46) : const Color(0xFF92400E),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Owner Row
                        if (flat['owner'] != null) ...[
                          Row(
                            children: [
                              const Icon(Icons.person_outline, color: Color(0xFF6C5CE7), size: 16),
                              const SizedBox(width: 4),
                              Text(
                                'Owner: ${flat['owner']}',
                                style: const TextStyle(
                                  color: Color(0xFF6B7280),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                        // Location Row
                        Text(
                          'Block ${flat['block']} • Floor ${flat['floor']}',
                          style: const TextStyle(
                            color: Color(0xFF9CA3AF),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Positioned(
      bottom: 96,
      right: 24,
      child: GestureDetector(
        onTap: () => _navigateTo("generate-flats"),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6C5CE7), Color(0xFF5B4CD4)],
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C5CE7).withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.add, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}

// Extension to capitalize strings
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}