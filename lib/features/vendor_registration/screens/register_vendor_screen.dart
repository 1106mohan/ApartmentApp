import 'package:flutter/material.dart';

class RegisterVendorScreen extends StatefulWidget {
  const RegisterVendorScreen({super.key});

  @override
  State<RegisterVendorScreen> createState() =>
      _RegisterVendorScreenState();
}

class _RegisterVendorScreenState
    extends State<RegisterVendorScreen> {

  final _formKey = GlobalKey<FormState>();

  final vendorNameController =
  TextEditingController();

  final businessNameController =
  TextEditingController();

  final mobileController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final addressController =
  TextEditingController();

  final experienceController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  String selectedCategory = "Plumber";

  final categories = [
    "Plumber",
    "Electrician",
    "Cleaner",
    "Painter",
    "Car Wash",
    "Gardening",
  ];

  static const primaryColor =
  Color(0xFF6C5CE7);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              /// HEADER
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                    24, 20, 24, 30),

                decoration:
                const BoxDecoration(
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

                    IconButton(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Register Vendor",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Submit your vendor profile for approval",
                      style: TextStyle(
                        color:
                        Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(20),

                child: Form(
                  key: _formKey,

                  child: Column(
                    children: [

                      buildField(
                        "Vendor Name",
                        vendorNameController,
                        Icons.person,
                      ),

                      buildField(
                        "Business Name",
                        businessNameController,
                        Icons.business,
                      ),

                      Container(
                        margin:
                        const EdgeInsets.only(
                            bottom: 15),

                        child:
                        DropdownButtonFormField<
                            String>(
                          value:
                          selectedCategory,

                          decoration:
                          InputDecoration(
                            labelText:
                            "Service Category",
                            prefixIcon:
                            const Icon(
                              Icons
                                  .handyman,
                            ),
                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  14),
                            ),
                          ),

                          items: categories
                              .map(
                                (e) =>
                                DropdownMenuItem(
                                  value: e,
                                  child:
                                  Text(e),
                                ),
                          )
                              .toList(),

                          onChanged:
                              (value) {
                            setState(() {
                              selectedCategory =
                              value!;
                            });
                          },
                        ),
                      ),

                      buildField(
                        "Mobile Number",
                        mobileController,
                        Icons.phone,
                        keyboardType:
                        TextInputType
                            .phone,
                      ),

                      buildField(
                        "Email",
                        emailController,
                        Icons.email,
                        keyboardType:
                        TextInputType
                            .emailAddress,
                      ),

                      buildField(
                        "Address",
                        addressController,
                        Icons.location_on,
                      ),

                      buildField(
                        "Experience (Years)",
                        experienceController,
                        Icons.access_time,
                        keyboardType:
                        TextInputType
                            .number,
                      ),

                      buildPasswordField(
                        "Password",
                        passwordController,
                        showPassword,
                            () {
                          setState(() {
                            showPassword =
                            !showPassword;
                          });
                        },
                      ),

                      buildPasswordField(
                        "Confirm Password",
                        confirmPasswordController,
                        showConfirmPassword,
                            () {
                          setState(() {
                            showConfirmPassword =
                            !showConfirmPassword;
                          });
                        },
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 56,

                        child:
                        ElevatedButton(
                          onPressed: () {

                            if (_formKey
                                .currentState!
                                .validate()) {

                              if (passwordController
                                  .text !=
                                  confirmPasswordController
                                      .text) {

                                ScaffoldMessenger
                                    .of(
                                    context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Passwords do not match",
                                    ),
                                  ),
                                );

                                return;
                              }

                              Navigator.pushNamed(
                                context,
                                '/vendor-registration-success',
                              );
                            }
                          },

                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            primaryColor,
                            foregroundColor:
                            Colors.white,
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  16),
                            ),
                          ),

                          child:
                          const Text(
                            "Register Vendor",
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 56,

                        child:
                        OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/login',
                                  (route) =>
                              false,
                            );
                          },
                          child:
                          const Text(
                            "Already Have Account",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField(
      String label,
      TextEditingController controller,
      IconData icon, {
        TextInputType keyboardType =
            TextInputType.text,
      }) {
    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,

        validator: (value) {
          if (value == null ||
              value.isEmpty) {
            return "$label is required";
          }
          return null;
        },

        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
                14),
          ),
        ),
      ),
    );
  }

  Widget buildPasswordField(
      String label,
      TextEditingController controller,
      bool visible,
      VoidCallback onToggle,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: !visible,

        validator: (value) {
          if (value == null ||
              value.isEmpty) {
            return "$label is required";
          }
          return null;
        },

        decoration: InputDecoration(
          labelText: label,
          prefixIcon:
          const Icon(Icons.lock),
          suffixIcon:
          IconButton(
            icon: Icon(
              visible
                  ? Icons.visibility
                  : Icons
                  .visibility_off,
            ),
            onPressed: onToggle,
          ),
          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
                14),
          ),
        ),
      ),
    );
  }
}