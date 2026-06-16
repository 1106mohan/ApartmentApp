import 'package:flutter/material.dart';

class BlockManagementScreen extends StatefulWidget {
  const BlockManagementScreen({super.key});

  @override
  State<BlockManagementScreen> createState() => _BlockManagementScreenState();
}

class _BlockManagementScreenState extends State<BlockManagementScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Mock data similar to the React state
  final List<Map<String, dynamic>> _stats = [
    {"label": "Total Blocks", "value": "4", "color": "#6C5CE7"},
    {"label": "Total Flats", "value": "200", "color": "#10B981"},
    {"label": "Occupied", "value": "180", "color": "#F59E0B"},
    {"label": "Vacant", "value": "20", "color": "#EF4444"},
  ];

  final List<Map<String, dynamic>> _blocks = [
    {
      "id": 1,
      "name": "Block A",
      "totalFlats": 120,
      "occupied": 95,
      "vacant": 25,
      "floors": 12,
    },
    {
      "id": 2,
      "name": "Block B",
      "totalFlats": 80,
      "occupied": 70,
      "vacant": 10,
      "floors": 8,
    },
    {
      "id": 3,
      "name": "Block C",
      "totalFlats": 60,
      "occupied": 50,
      "vacant": 10,
      "floors": 6,
    },
    {
      "id": 4,
      "name": "Block D",
      "totalFlats": 40,
      "occupied": 35,
      "vacant": 5,
      "floors": 4,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Helper to navigate (simulating the onNavigate prop)
  void _navigateTo(String screenName, [Map<String, dynamic>? data]) {
    // Note: These route names should match what's defined in your main.dart
    String routeName = '/';

    switch (screenName) {
      case "create-block":
        routeName = '/create-block';
        break;
      case "flat-management":
        routeName = '/flat-management';
        break;
      default:
        return;
    }

    // If data is needed, you would typically pass arguments:
    // Navigator.pushNamed(context, routeName, arguments: data);
    Navigator.pushNamed(context, routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: Stack(
        children: [
          // Main Scrollable Content
          SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(),
                _buildStats(),
                _buildSearch(),
                _buildBlocksList(),
                const SizedBox(height: 100), // Bottom padding for FAB
              ],
            ),
          ),
          // Floating Action Button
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
            'Block Management',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Manage apartment blocks and flats',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Transform.translate(
      offset: const Offset(0, -12), // -mt-3
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: _stats.map((stat) {
            return Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2), // gap-2 (approximate distribution)
                padding: const EdgeInsets.all(12), // p-3
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      stat['value'],
                      style: TextStyle(
                        color: _parseColor(stat['color']),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      stat['label'],
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search blocks...',
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF6C5CE7), width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildBlocksList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: _blocks.map((block) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12), // space-y-3
            padding: const EdgeInsets.all(16), // p-4
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16), // rounded-2xl
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header Section
                Row(
                  children: [
                    Container(
                      width: 56, // w-14
                      height: 56, // h-14
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF6C5CE7), Color(0xFF5B4CD4)],
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      child: const Icon(Icons.apartment, color: Colors.white, size: 28), // Building2
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            block['name'],
                            style: const TextStyle(
                              color: Color(0xFF1F2937),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${block['floors']} Floors',
                            style: const TextStyle(
                              color: Color(0xFF6B7280),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16), // mb-4

                // Stats Grid
                Row(
                  children: [
                    _buildStatTile("${block['totalFlats']}", "Total", const Color(0xFFF8F9FD), const Color(0xFF1F2937)),
                    const SizedBox(width: 12),
                    _buildStatTile("${block['occupied']}", "Occupied", const Color(0xFFD1FAE5), const Color(0xFF10B981)),
                    const SizedBox(width: 12),
                    _buildStatTile("${block['vacant']}", "Vacant", const Color(0xFFFEF3C7), const Color(0xFFF59E0B)),
                  ],
                ),
                const SizedBox(height: 16), // mb-4

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _navigateTo("flat-management", block),
                        icon: const Icon(Icons.visibility, size: 16), // Eye
                        label: const Text("View Flats"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildIconButton(Icons.edit, const Color(0xFFEEF2FF), const Color(0xFF6C5CE7)), // Edit
                    const SizedBox(width: 8),
                    _buildIconButton(Icons.delete_outline, const Color(0xFFFEE2E2), const Color(0xFFEF4444)), // Trash2
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatTile(String value, String label, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: textColor.withOpacity(0.7), // Slight dimming for label
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, Color bgColor, Color iconColor) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        icon: Icon(icon, color: iconColor, size: 18),
        onPressed: () {
          // Add edit/delete logic here
        },
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(
          minWidth: 40,
          minHeight: 40,
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Positioned(
      bottom: 96, // bottom-24 (24 * 4 = 96)
      right: 24,
      child: GestureDetector(
        onTap: () => _navigateTo("create-block"),
        child: Container(
          width: 56, // w-14
          height: 56, // h-14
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
          child: const Icon(Icons.add, color: Colors.white, size: 24), // Plus
        ),
      ),
    );
  }

  Color _parseColor(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF' + hexColor;
    }
    return Color(int.parse(hexColor, radix: 16));
  }
}