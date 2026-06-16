import 'package:flutter/material.dart';
import 'parcel_list_screen.dart';

class ParcelCollectionScreen extends StatefulWidget {
  const ParcelCollectionScreen({super.key});

  @override
  State<ParcelCollectionScreen> createState() =>
      _ParcelCollectionScreenState();
}

class _ParcelCollectionScreenState
    extends State<ParcelCollectionScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _collectedByController =
  TextEditingController();

  final TextEditingController _relationController =
  TextEditingController();

  final TextEditingController _mobileController =
  TextEditingController();

  final TextEditingController _otpController =
  TextEditingController();

  final TextEditingController _remarksController =
  TextEditingController();

  @override
  void dispose() {
    _collectedByController.dispose();
    _relationController.dispose();
    _mobileController.dispose();
    _otpController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ParcelItem parcel =
    ModalRoute.of(context)!.settings.arguments
    as ParcelItem;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6C5CE7),
                    Color(0xFF5B4CD4),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back,
                            color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          "Back",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Parcel Collection",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${parcel.resident} • ${parcel.flat}",
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [

                      _infoCard(parcel),

                      const SizedBox(height: 20),

                      _textField(
                        controller:
                        _collectedByController,
                        label: "Collected By",
                        hint:
                        "Enter person name",
                        icon: Icons.person,
                      ),

                      const SizedBox(height: 16),

                      _textField(
                        controller:
                        _relationController,
                        label: "Relationship",
                        hint:
                        "Owner / Wife / Son / Tenant",
                        icon: Icons.people,
                      ),

                      const SizedBox(height: 16),

                      _textField(
                        controller:
                        _mobileController,
                        label: "Mobile Number",
                        hint: "Enter mobile number",
                        icon: Icons.phone,
                        keyboardType:
                        TextInputType.phone,
                      ),

                      const SizedBox(height: 16),

                      _textField(
                        controller: _otpController,
                        label: "OTP Verification",
                        hint: "Enter OTP",
                        icon: Icons.lock,
                        keyboardType:
                        TextInputType.number,
                      ),

                      const SizedBox(height: 16),

                      TextFormField(
                        controller:
                        _remarksController,
                        maxLines: 4,
                        decoration:
                        InputDecoration(
                          labelText: "Remarks",
                          hintText:
                          "Additional notes",
                          filled: true,
                          fillColor:
                          Colors.white,
                          border:
                          OutlineInputBorder(
                            borderRadius:
                            BorderRadius
                                .circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        padding:
                        const EdgeInsets.all(16),
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(12),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.camera_alt,
                              size: 50,
                              color:
                              Color(0xFF6C5CE7),
                            ),
                            const SizedBox(
                                height: 8),
                            const Text(
                              "Upload Collection Proof",
                            ),
                            const SizedBox(
                                height: 8),
                            ElevatedButton(
                              onPressed: () {
                                // Image picker here
                              },
                              child: const Text(
                                "Take Photo",
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child:
                        ElevatedButton(
                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            const Color(
                                0xFF10B981),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  14),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey
                                .currentState!
                                .validate()) {
                              _showSuccessDialog(
                                  context);
                            }
                          },
                          child: const Text(
                            "Mark Parcel Collected",
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 16,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(ParcelItem parcel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _row("Parcel ID", parcel.id),
          _row("Resident", parcel.resident),
          _row("Flat", parcel.flat),
          _row("Partner", parcel.partner),
          _row("Package", parcel.packageType),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null ||
            value.trim().isEmpty) {
          return "Required";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showSuccessDialog(
      BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(16),
        ),
        title: const Text(
            "Collection Successful"),
        content: const Text(
          "Parcel has been marked as collected.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }
}