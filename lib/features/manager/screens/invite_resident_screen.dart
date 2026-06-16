import 'package:flutter/material.dart';

class InviteResidentScreen extends StatefulWidget {
  const InviteResidentScreen({super.key});

  @override
  State<InviteResidentScreen> createState() =>
      _InviteResidentScreenState();
}

class _InviteResidentScreenState
    extends State<InviteResidentScreen> {
  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  String selectedFlat = '';
  String residentType = 'owner';

  final List<String> flats = [
    'A101',
    'A102',
    'B101',
    'B102',
  ];

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  void handleSend() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Invitation Sent'),
          content: Text(
            'Invitation sent to ${nameController.text}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: const Color(0xFFE5E7EB),
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14000000),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            bottom: 80,
          ),
          child: Column(
            children: [
              _buildHeader(),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _buildNameField(),
                    const SizedBox(height: 16),

                    _buildEmailField(),
                    const SizedBox(height: 16),

                    _buildMobileField(),
                    const SizedBox(height: 16),

                    _buildFlatSelection(),
                    const SizedBox(height: 16),

                    _buildResidentType(),
                    const SizedBox(height: 24),

                    _buildButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        24,
        20,
        24,
        24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF5B4CD4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back,
                  color: Colors.white70,
                ),
                SizedBox(width: 8),
                Text(
                  'Back',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Invite Resident',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Send invitation to new resident',
            style: TextStyle(
              color: Colors.white.withOpacity(.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNameField() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(
            Icons.person,
            color: Color(0xFF9CA3AF),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: InputBorder.none,
                labelText: 'Resident Name *',
                hintText: 'Enter full name',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(
            Icons.email,
            color: Color(0xFF9CA3AF),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: emailController,
              keyboardType:
              TextInputType.emailAddress,
              decoration: const InputDecoration(
                border: InputBorder.none,
                labelText: 'Email *',
                hintText: 'Enter email address',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileField() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(
            Icons.phone,
            color: Color(0xFF9CA3AF),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: mobileController,
              keyboardType:
              TextInputType.phone,
              decoration: const InputDecoration(
                border: InputBorder.none,
                labelText: 'Mobile *',
                hintText: '+91 XXXXX XXXXX',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlatSelection() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(
            Icons.home,
            color: Color(0xFF9CA3AF),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: selectedFlat.isEmpty
                  ? null
                  : selectedFlat,
              decoration: const InputDecoration(
                border: InputBorder.none,
                labelText: 'Select Flat *',
              ),
              hint: const Text(
                'Choose flat...',
              ),
              items: flats
                  .map(
                    (flat) =>
                    DropdownMenuItem(
                      value: flat,
                      child: Text(flat),
                    ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedFlat =
                      value ?? '';
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResidentType() {
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            'Resident Type *',
            style: TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                  const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(
                        12),
                  ),
                  child: RadioListTile<String>(
                    value: 'owner',
                    groupValue: residentType,
                    activeColor:
                    const Color(
                        0xFF6C5CE7),
                    dense: true,
                    contentPadding:
                    EdgeInsets.zero,
                    title: const Text(
                      'Owner',
                    ),
                    onChanged: (value) {
                      setState(() {
                        residentType =
                        value!;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Container(
                  padding:
                  const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFF8F9FD),
                    borderRadius:
                    BorderRadius.circular(
                        12),
                  ),
                  child: RadioListTile<String>(
                    value: 'tenant',
                    groupValue: residentType,
                    activeColor:
                    const Color(
                        0xFF6C5CE7),
                    dense: true,
                    contentPadding:
                    EdgeInsets.zero,
                    title: const Text(
                      'Tenant',
                    ),
                    onChanged: (value) {
                      setState(() {
                        residentType =
                        value!;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              minimumSize:
              const Size.fromHeight(56),
              side: const BorderSide(
                color: Color(0xFFE5E7EB),
                width: 2,
              ),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: ElevatedButton(
            onPressed: handleSend,
            style: ElevatedButton.styleFrom(
              backgroundColor:
              const Color(0xFF6C5CE7),
              elevation: 8,
              minimumSize:
              const Size.fromHeight(56),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Send Invitation',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}