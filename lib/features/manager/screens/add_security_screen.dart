import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:intl/intl.dart';


/// FileName: add_security_screen.dart
class AddSecurityScreen extends StatefulWidget {
  const AddSecurityScreen({super.key});

  @override
  State<AddSecurityScreen> createState() => _AddSecurityScreenState();
}

class _AddSecurityScreenState extends State<AddSecurityScreen> {
  // --- GLOBAL KEYS FOR VALIDATION ---
  final _formKey = GlobalKey<FormState>();

  // --- TEXT EDITING CONTROLLERS ---
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _empIdController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _emergencyNameController = TextEditingController();
  final TextEditingController _emergencyRelationController = TextEditingController();
  final TextEditingController _emergencyPhoneController = TextEditingController();

  // --- DROPDOWN VALUE HOLDERS ---
  String? _selectedGender;
  String? _selectedShift;
  String? _selectedEmploymentType;
  String? _selectedGate;

  // --- DATE HOLDERS ---
  DateTime? _selectedDob;
  DateTime? _selectedJoiningDate;

  // --- STATE FLAGS ---
  bool _isActive = true;
  bool _isUploading = false;

  @override
  void dispose() {
    // Dispose controllers to free memory
    _nameController.dispose();
    _empIdController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _emergencyNameController.dispose();
    _emergencyRelationController.dispose();
    _emergencyPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), // App Background
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100), // Space for bottom bar
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              _buildProfileSection(),

              const SizedBox(height: 24),

              // Personal Information Card
              _buildSectionCard(
                title: "Personal Information",
                icon: PhosphorIcons.user,
                child: Column(
                  children: [
                    _buildTextFormField(
                      controller: _nameController,
                      label: "Full Name",
                      hint: "e.g. Kumar Sanu",
                      validator: (val) => val!.isEmpty ? "Name is required" : null,
                      prefixIcon: PhosphorIcons.user,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _empIdController,
                      label: "Employee ID",
                      hint: "e.g. SEC004",
                      validator: (val) => val!.isEmpty ? "Employee ID is required" : null,
                      prefixIcon: PhosphorIcons.identificationCard,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _mobileController,
                      label: "Mobile Number",
                      hint: "10 digit number",
                      keyboardType: TextInputType.phone,
                      validator: (val) {
                        if (val!.isEmpty) return "Mobile number is required";
                        if (val.length != 10) return "Enter valid 10 digit number";
                        return null;
                      },
                      prefixIcon: PhosphorIcons.phone,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _emailController,
                      label: "Email Address",
                      hint: "staff@apartment.com",
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: PhosphorIcons.envelope,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDropdown(
                            label: "Gender",
                            value: _selectedGender,
                            items: const ['Male', 'Female', 'Other'],
                            prefixIcon: PhosphorIcons.genderIntersex,
                            onChanged: (val) => setState(() => _selectedGender = val),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildDatePickerField(
                            label: "Date of Birth",
                            date: _selectedDob,
                            onTap: () => _selectDate(context, true),
                            prefixIcon: PhosphorIcons.cake,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Work Information Card
              _buildSectionCard(
                title: "Work Information",
                icon: PhosphorIcons.briefcase,
                child: Column(
                  children: [
                    _buildDropdown(
                      label: "Shift *",
                      value: _selectedShift,
                      items: const ['Morning Shift', 'Afternoon Shift', 'Night Shift'],
                      validator: (val) => val == null ? "Shift is required" : null,
                      prefixIcon: PhosphorIcons.clock,
                      onChanged: (val) => setState(() => _selectedShift = val),
                    ),
                    const SizedBox(height: 16),
                    _buildDropdown(
                      label: "Employment Type",
                      value: _selectedEmploymentType,
                      items: const ['Full Time', 'Part Time', 'Contract'],
                      prefixIcon: PhosphorIcons.usersThree,
                      onChanged: (val) => setState(() => _selectedEmploymentType = val),
                    ),
                    const SizedBox(height: 16),
                    _buildDatePickerField(
                      label: "Joining Date",
                      date: _selectedJoiningDate,
                      onTap: () => _selectDate(context, false),
                      prefixIcon: PhosphorIcons.calendarCheck,
                    ),
                    const SizedBox(height: 16),
                    _buildDropdown(
                      label: "Assigned Gate",
                      value: _selectedGate,
                      items: const ['Main Gate', 'North Gate', 'South Gate', 'Parking Gate'],
                      prefixIcon: PhosphorIcons.door,
                      onChanged: (val) => setState(() => _selectedGate = val),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Address Information Card
              _buildSectionCard(
                title: "Address Information",
                icon: PhosphorIcons.mapPin,
                child: Column(
                  children: [
                    _buildTextFormField(
                      controller: _addressController,
                      label: "Address Line",
                      hint: "Street, House No",
                      prefixIcon: PhosphorIcons.houseLine,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextFormField(
                            controller: _cityController,
                            label: "City",
                            hint: "City",
                            prefixIcon: PhosphorIcons.buildings,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextFormField(
                            controller: _stateController,
                            label: "State",
                            hint: "State",
                            prefixIcon: PhosphorIcons.globeHemisphereWest,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _pincodeController,
                      label: "Pincode",
                      hint: "000000",
                      keyboardType: TextInputType.number,
                      prefixIcon: PhosphorIcons.stamp,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Account Information Card
              _buildSectionCard(
                title: "Account Information",
                icon: PhosphorIcons.shieldCheck,
                child: Column(
                  children: [
                    _buildReadOnlyField(
                      label: "Username (Auto Generated)",
                      value: "${_nameController.text.toLowerCase().replaceAll(' ', '.')}@security",
                    ),
                    const SizedBox(height: 16),
                    _buildReadOnlyField(
                      label: "Temporary Password",
                      value: "Temp@12345",
                    ),
                    const SizedBox(height: 16),
                    _buildReadOnlyField(
                      label: "Role",
                      value: "SECURITY",
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Status",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF636E72),
                          ),
                        ),
                        Switch(
                          value: _isActive,
                          onChanged: (val) => setState(() => _isActive = val),
                          activeColor: const Color(0xFF6C5CE7),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Emergency Contact Card
              _buildSectionCard(
                title: "Emergency Contact",
                icon: PhosphorIcons.firstAid,
                child: Column(
                  children: [
                    _buildTextFormField(
                      controller: _emergencyNameController,
                      label: "Contact Name",
                      hint: "Enter contact name",
                      prefixIcon: PhosphorIcons.user,
                    ),
                    _buildTextFormField(
                      controller: _emergencyRelationController,
                      label: "Relationship",
                      hint: "Father, Mother, Spouse",
                      prefixIcon: PhosphorIcons.users,
                    ),

                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: _emergencyPhoneController,
                      label: "Phone Number",
                      hint: "10 digit number",
                      keyboardType: TextInputType.phone,
                      prefixIcon: PhosphorIcons.phoneCall,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Documents Card
              _buildSectionCard(
                title: "Documents",
                icon: PhosphorIcons.files,
                child: Column(
                  children: [
                    _buildUploadButton("Upload ID Proof"),
                    const SizedBox(height: 12),
                    _buildUploadButton("Upload Security License"),
                    const SizedBox(height: 12),
                    if (_isUploading)
                      Column(
                        children: [
                          LinearProgressIndicator(
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6C5CE7)),
                          ),
                          const SizedBox(height: 8),
                          Text("Uploading...", style: GoogleFonts.poppins(fontSize: 12)),
                        ],
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Summary Card
              _buildSummaryCard(),

            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  // --- WIDGET BUILDERS ---

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(PhosphorIcons.arrowLeft, color: Color(0xFF2D3436)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Add Security Staff",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
          Text(
            "Create a new security account",
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF636E72),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Stack(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFDFE6E9),
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=a042581f4e29026704d'),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C5CE7),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(PhosphorIcons.camera, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "Upload Photo",
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6C5CE7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required IconData icon, required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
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

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? prefixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF2D3436)),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(color: const Color(0xFFB2BEC3)),
            filled: true,
            fillColor: const Color(0xFFF8F9FD),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: const Color(0xFF6C5CE7), size: 20) : null,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
    IconData? prefixIcon,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          validator: validator,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF8F9FD),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: const Color(0xFF6C5CE7), size: 20) : null,
          ),
          style: GoogleFonts.poppins(color: const Color(0xFF2D3436), fontSize: 14),
          items: items
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          ))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildDatePickerField({
    required String label,
    DateTime? date,
    required VoidCallback onTap,
    IconData? prefixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FD),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                if (prefixIcon != null)
                  Icon(prefixIcon, color: const Color(0xFF6C5CE7), size: 20),
                const SizedBox(width: 12),
                Text(
                  date != null ? DateFormat('dd MMM yyyy').format(date) : "Select Date",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: date != null ? const Color(0xFF2D3436) : const Color(0xFFB2BEC3),
                  ),
                ),
                const Spacer(),
                const Icon(PhosphorIcons.caretDown, color: Color(0xFF636E72), size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReadOnlyField({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF636E72),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F2F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xFF2D3436),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(PhosphorIcons.lockKey, color: Color(0xFFB2BEC3), size: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUploadButton(String label) {
    return InkWell(
      onTap: () {
        setState(() => _isUploading = true);
        Future.delayed(const Duration(seconds: 2), () {
          setState(() => _isUploading = false);
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF6C5CE7), width: 1.5, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFF6C5CE7).withOpacity(0.05),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(PhosphorIcons.uploadSimple, color: Color(0xFF6C5CE7)),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: const Color(0xFF6C5CE7),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF6C5CE7),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Summary",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _SummaryRow(label: "Employee ID", value: _empIdController.text.isEmpty ? "---" : _empIdController.text),
          const SizedBox(height: 12),
          _SummaryRow(label: "Shift", value: _selectedShift ?? "---"),
          const SizedBox(height: 12),
          _SummaryRow(label: "Mobile", value: _mobileController.text.isEmpty ? "---" : _mobileController.text),
          const SizedBox(height: 12),
          _SummaryRow(label: "Role", value: "SECURITY"),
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
          )
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF6C5CE7)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF6C5CE7),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C5CE7), Color(0xFF8E7CF5)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C5CE7).withOpacity(0.4),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _showSuccessDialog(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    "Create Security Account",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- LOGIC HELPERS ---

  Future<void> _selectDate(BuildContext context, bool isDob) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF6C5CE7), // header background color
              onPrimary: Colors.white, // header text color
              onSurface: Color(0xFF2D3436), // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF6C5CE7), // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isDob) {
          _selectedDob = picked;
        } else {
          _selectedJoiningDate = picked;
        }
      });
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00B894).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    PhosphorIcons.checkCircle,
                    color: Color(0xFF00B894),
                    size: 48,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Security Account Created",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Invitation has been sent successfully to the staff member.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF636E72),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(dialogContext).pop(); // Close dialog
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF6C5CE7)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          "Done",
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF6C5CE7),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(dialogContext).pop(); // Close dialog
                          _formKey.currentState!.reset(); // Reset form
                          setState(() {
                            // Reset dropdowns manually if needed
                            _selectedGender = null;
                            _selectedShift = null;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C5CE7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          "Create Another",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// --- HELPER WIDGETS ---

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: Colors.white70,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}