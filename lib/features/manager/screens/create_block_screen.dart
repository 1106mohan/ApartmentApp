import 'package:flutter/material.dart';

class CreateBlockScreen extends StatefulWidget {
  const CreateBlockScreen({super.key});

  @override
  State<CreateBlockScreen> createState() => _CreateBlockScreenState();
}
class _CreateBlockScreenState extends State<CreateBlockScreen> {
  // State variables
  final TextEditingController _blockNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _floorsController = TextEditingController();

  String _blockType = 'residential'; // Default value

  @override
  void dispose() {
    _blockNameController.dispose();
    _descriptionController.dispose();
    _floorsController.dispose();
    super.dispose();
  }

  void _handleSave() {
    // Logic to save block would go here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Block ${_blockNameController.text} created successfully!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Flutter is Scaffold-based, but to match the 'bg-[#F8F9FD] min-h-screen'
      // and pb-20 behavior strictly, we wrap in a Container.
      body: Container(
        color: const Color(0xFFF8F9FD),
        child: Column(
          children: [
            // Header Section
            // Matches: bg-gradient-to-br from-[#6C5CE7] to-[#5B4CD4] px-6 pt-12 pb-6
            _buildHeader(),

            // Form Section
            // Matches: px-6 mt-6 space-y-4 pb-20
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 100), // pb-20 approx 80-100px
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBlockNameInput(),
                    const SizedBox(height: 16),
                    _buildDescriptionInput(),
                    const SizedBox(height: 16),
                    _buildFloorsInput(),
                    const SizedBox(height: 16),
                    _buildBlockTypeSelector(),
                    const SizedBox(height: 24),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24), // pt-12 converted to 48px (approx for status bar + padding)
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
          // Back Button
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },            child: Row(
              children: [
                const Icon(Icons.arrow_back_ios, color: Color(0xCCFFFFFF), size: 20), // ArrowLeft equivalent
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
          const SizedBox(height: 24), // mb-6
          const Text(
            'Create Block',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8), // mb-2
          Text(
            'Add a new block to your apartment',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockNameInput() {
    // Matches: bg-white rounded-xl p-4 shadow-sm border border-[#E5E7EB]
    return _buildInputCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Block Name *',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.apartment, color: Color(0xFF9CA3AF), size: 20), // Building2 equivalent
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _blockNameController,
                  decoration: const InputDecoration(
                    hintText: 'e.g., Block A',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                  ),
                  style: const TextStyle(color: Color(0xFF1F2937)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionInput() {
    return _buildInputCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Description',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _descriptionController,
            maxLines: 4, // rows={4}
            decoration: const InputDecoration(
              hintText: 'Enter block description',
              border: InputBorder.none,
              hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
            ),
            style: const TextStyle(color: Color(0xFF1F2937)),
          ),
        ],
      ),
    );
  }

  Widget _buildFloorsInput() {
    return _buildInputCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Number of Floors *',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _floorsController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'e.g., 12',
              border: InputBorder.none,
              hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
            ),
            style: const TextStyle(color: Color(0xFF1F2937)),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockTypeSelector() {
    final types = ['residential', 'commercial', 'mixed'];

    return _buildInputCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Block Type *',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12), // mb-3
          Column(
            children: types.map((type) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8), // space-y-2
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _blockType = type;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12), // p-3
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FD),
                      borderRadius: BorderRadius.circular(8), // rounded-lg
                      // Optional: Add border if selected for better UX, though not in original CSS
                      border: _blockType == type
                          ? Border.all(color: const Color(0xFF6C5CE7), width: 1)
                          : null,
                    ),
                    child: Row(
                      children: [
                        Radio<String>(
                          value: type,
                          groupValue: _blockType,
                          onChanged: (value) {
                            setState(() {
                              _blockType = value!;
                            });
                          },
                          activeColor: const Color(0xFF6C5CE7),
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          type.capitalize(),
                          style: const TextStyle(color: Color(0xFF1F2937)),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        // Cancel Button
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },            child: Container(
              height: 56, // py-4 approx height
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12), // gap-3
        // Save Button
        Expanded(
          child: GestureDetector(
            onTap: _handleSave,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6C5CE7).withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'Save Block',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Helper widget to replicate the white card style
  Widget _buildInputCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16), // p-4
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12), // rounded-xl
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

// Extension to capitalize strings like the React code did
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}