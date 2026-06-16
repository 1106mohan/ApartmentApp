import 'package:flutter/material.dart';
import 'dart:math' as math;

class GenerateFlatsScreen extends StatefulWidget {
  const GenerateFlatsScreen({super.key});

  @override
  State<GenerateFlatsScreen> createState() => _GenerateFlatsScreenState();
}

class _GenerateFlatsScreenState extends State<GenerateFlatsScreen> {
  final List<String> _blocks = ["A", "B", "C", "D"];

  String _selectedBlock = "A";
  final TextEditingController _startFlatController = TextEditingController(text: "101");
  final TextEditingController _endFlatController = TextEditingController(text: "110");

  @override
  void dispose() {
    _startFlatController.dispose();
    _endFlatController.dispose();
    super.dispose();
  }

  List<String> _generatePreview() {
    int start = int.tryParse(_startFlatController.text) ?? 101;
    int end = int.tryParse(_endFlatController.text) ?? 110;

    // Limit preview to 10 items max as per React logic (start + 9)
    int limit = math.min(end, start + 9);

    List<String> preview = [];
    for (int i = start; i <= limit; i++) {
      preview.add("$_selectedBlock$i");
    }
    return preview;
  }

  int _getRemainingCount() {
    int start = int.tryParse(_startFlatController.text) ?? 101;
    int end = int.tryParse(_endFlatController.text) ?? 110;
    int diff = end - start;
    return diff > 9 ? diff - 9 : 0;
  }

  void _handleGenerate() {
    String start = _startFlatController.text;
    String end = _endFlatController.text;

    // Show SnackBar/Alert equivalent
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Generated flats from $_selectedBlock$start to $_selectedBlock$end'),
        backgroundColor: const Color(0xFF6C5CE7),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 100), // pt-6, pb-20 approx
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBlockSelector(),
                  const SizedBox(height: 16),
                  _buildInputCard(
                    label: "Starting Flat Number *",
                    controller: _startFlatController,
                    placeholder: "e.g., 101",
                  ),
                  const SizedBox(height: 16),
                  _buildInputCard(
                    label: "Ending Flat Number *",
                    controller: _endFlatController,
                    placeholder: "e.g., 110",
                  ),
                  const SizedBox(height: 16),
                  _buildPreviewCard(),
                  const SizedBox(height: 24),
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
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
            'Generate Flats',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Auto-generate multiple flats',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Block *',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: _blocks.map((block) {
              final isSelected = _selectedBlock == block;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8), // gap-2
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedBlock = block;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF6C5CE7) : const Color(0xFFF8F9FD),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Block $block',
                        style: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFF6B7280),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  Widget _buildInputCard({
    required String label,
    required TextEditingController controller,
    required String placeholder,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: placeholder,
              border: InputBorder.none,
              hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 18,
            ),
            onChanged: (_) => setState(() {}), // Rebuild to update preview
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard() {
    final previewList = _generatePreview();

    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preview',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.5, // Approximate for py-3 px-2 text-sm
            ),
            itemCount: previewList.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  previewList[index],
                  style: const TextStyle(
                    color: Color(0xFF6C5CE7),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
          if (_getRemainingCount() > 0) ...[
            const SizedBox(height: 8),
            Center(
              child: Text(
                '+${_getRemainingCount()} more flats',
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 56,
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
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: _handleGenerate,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6C5CE7).withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'Generate',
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
}