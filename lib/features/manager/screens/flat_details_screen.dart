import 'package:flutter/material.dart';

// Model class representing the Flat data structure
class FlatModel {
  final String number;
  final String block;
  final String floor;
  final String status;
  final String? owner;

  FlatModel({
    required this.number,
    required this.block,
    required this.floor,
    required this.status,
    this.owner,
  });

  // Factory constructor to handle dynamic data (e.g., from API or JSON)
  factory FlatModel.fromJson(Map<String, dynamic> json) {
    return FlatModel(
      number: json['number']?.toString() ?? '',
      block: json['block']?.toString() ?? '',
      floor: json['floor']?.toString() ?? '',
      status: json['status']?.toString() ?? 'vacant',
      owner: json['owner']?.toString(),
    );
  }
}

class FlatDetailsScreen extends StatefulWidget {
  final FlatModel flat;

  const FlatDetailsScreen({
    super.key,
    required this.flat,
  });

  @override
  State<FlatDetailsScreen> createState() => _FlatDetailsScreenState();
}

class _FlatDetailsScreenState extends State<FlatDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final flat = widget.flat;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF6C5CE7), Color(0xFF5B4CD4)],
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24.0),
                        bottomRight: Radius.circular(24.0),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(24.0, 48.0, 24.0, 96.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Back Button
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          splashColor: Colors.white.withOpacity(0.1),
                          highlightColor: Colors.transparent,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.arrow_back_ios_new,
                                size: 20,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Back',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Header Content
                        Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.home_rounded,
                                size: 40,
                                color: Color(0xFF6C5CE7),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Flat ${flat.number}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Block ${flat.block} • Floor ${flat.floor}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Details Content (Overlapping Header)
                  Transform.translate(
                    offset: const Offset(0, -60),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        children: [
                          // Flat Information Card
                          _buildInfoCard(
                            title: 'Flat Information',
                            children: [
                              _buildDetailRow('Flat Number', flat.number),
                              _buildDetailRow('Block', 'Block ${flat.block}'),
                              _buildDetailRow('Floor', flat.floor),
                              _buildDetailRow(
                                'Status',
                                '',
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: flat.status == "occupied"
                                        ? const Color(0xFFD1FAE5)
                                        : const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    _capitalize(flat.status),
                                    style: TextStyle(
                                      color: flat.status == "occupied"
                                          ? const Color(0xFF065F46)
                                          : const Color(0xFF92400E),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Owner Information Card (Conditional)
                          if (flat.owner != null && flat.owner!.isNotEmpty) ...[
                            _buildInfoCard(
                              title: 'Owner Information',
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEEF2FF),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.person_outline,
                                        size: 20,
                                        color: Color(0xFF6C5CE7),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Owner Name',
                                            style: TextStyle(
                                              color: Color(0xFF6B7280),
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            flat.owner!,
                                            style: const TextStyle(
                                              color: Color(0xFF1F2937),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            // Vehicle Information Card
                            _buildInfoCard(
                              title: 'Vehicle Information',
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF8F9FD),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.directions_car_outlined,
                                        size: 20,
                                        color: Color(0xFF6C5CE7),
                                      ),
                                      const SizedBox(width: 8),
                                      const Text(
                                        'MH 01 AB 1234',
                                        style: TextStyle(
                                          color: Color(0xFF1F2937),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                          BorderRadius.circular(6),
                                        ),
                                        child: const Text(
                                          'Car',
                                          style: TextStyle(
                                            color: Color(0xFF6B7280),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],

                          // Action Buttons
                          const SizedBox(height: 24),
                          _buildActionButton(
                            context,
                            label: 'Edit Flat',
                            icon: Icons.edit_outlined,
                            backgroundColor: const Color(0xFF6C5CE7),
                            textColor: Colors.white,
                            onPressed: () {
                              // Handle Edit Flat logic
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Edit Flat Tapped')),
                              );
                            },
                          ),
                          if (flat.status == "vacant")
                            _buildActionButton(
                              context,
                              label: 'Assign Resident',
                              icon: Icons.person_add_outlined,
                              backgroundColor: const Color(0xFF10B981),
                              textColor: Colors.white,
                              onPressed: () {
                                // Handle Assign Resident logic
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Assign Resident Tapped')),
                                );
                              },
                            ),
                          _buildActionButton(
                            context,
                            label: 'Deactivate Flat',
                            icon: Icons.cancel_outlined,
                            backgroundColor: Colors.white,
                            textColor: const Color(0xFFEF4444),
                            borderColor: const Color(0xFFEF4444),
                            onPressed: () {
                              // Handle Deactivate Flat logic
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Deactivate Flat Tapped')),
                              );
                            },
                          ),

                          const SizedBox(height: 40), // Bottom padding
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Widget? child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 16,
            ),
          ),
          if (child != null)
            child
          else
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF1F2937),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context, {
        required String label,
        required IconData icon,
        required Color backgroundColor,
        required Color textColor,
        Color? borderColor,
        required VoidCallback onPressed,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: borderColor != null
                ? BorderSide(color: borderColor, width: 2)
                : BorderSide.none,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}