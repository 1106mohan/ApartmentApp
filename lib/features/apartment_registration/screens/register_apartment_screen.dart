import 'package:flutter/material.dart';

class RegisterApartmentScreen extends StatefulWidget {
  const RegisterApartmentScreen({super.key});

  @override
  State<RegisterApartmentScreen> createState() =>
      _RegisterApartmentScreenState();
}

class _RegisterApartmentScreenState
    extends State<RegisterApartmentScreen> {

  final _formKey = GlobalKey<FormState>();

  final apartmentNameController =
  TextEditingController();

  final addressController =
  TextEditingController();

  final cityController =
  TextEditingController();

  final stateController =
  TextEditingController();

  final pincodeController =
  TextEditingController();

  final blocksController =
  TextEditingController();

  final flatsController =
  TextEditingController();

  final managerNameController =
  TextEditingController();

  final managerEmailController =
  TextEditingController();

  final managerMobileController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  static const primaryColor =
  Color(0xFF6C5CE7);

  static const backgroundColor =
  Color(0xFFF8F9FD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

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
                      "Register Apartment",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Submit your apartment for verification",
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

                      /// APARTMENT DETAILS
                      buildSectionTitle(
                          "Apartment Details"),

                      buildTextField(
                        "Apartment Name",
                        apartmentNameController,
                        Icons.apartment,
                      ),

                      buildTextField(
                        "Apartment Address",
                        addressController,
                        Icons.location_on,
                      ),

                      Row(
                        children: [

                          Expanded(
                            child:
                            buildTextField(
                              "City",
                              cityController,
                              Icons.location_city,
                            ),
                          ),

                          const SizedBox(
                              width: 10),

                          Expanded(
                            child:
                            buildTextField(
                              "State",
                              stateController,
                              Icons.map,
                            ),
                          ),
                        ],
                      ),

                      buildTextField(
                        "Pincode",
                        pincodeController,
                        Icons.pin_drop,
                        keyboardType:
                        TextInputType
                            .number,
                      ),

                      Row(
                        children: [

                          Expanded(
                            child:
                            buildTextField(
                              "Blocks",
                              blocksController,
                              Icons.grid_view,
                              keyboardType:
                              TextInputType
                                  .number,
                            ),
                          ),

                          const SizedBox(
                              width: 10),

                          Expanded(
                            child:
                            buildTextField(
                              "Flats",
                              flatsController,
                              Icons.home,
                              keyboardType:
                              TextInputType
                                  .number,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                          height: 20),

                      /// MANAGER DETAILS
                      buildSectionTitle(
                          "Manager Details"),

                      buildTextField(
                        "Manager Name",
                        managerNameController,
                        Icons.person,
                      ),

                      buildTextField(
                        "Manager Email",
                        managerEmailController,
                        Icons.email,
                        keyboardType:
                        TextInputType
                            .emailAddress,
                      ),

                      buildTextField(
                        "Manager Mobile",
                        managerMobileController,
                        Icons.phone,
                        keyboardType:
                        TextInputType.phone,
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

                      const SizedBox(
                          height: 25),

                      /// REGISTER BUTTON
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

                              Navigator
                                  .pushNamed(
                                context,
                                '/apartment-registration-success',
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
                            "Register Apartment",
                            style:
                            TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 56,

                        child:
                        OutlinedButton(
                          onPressed: () {
                            Navigator
                                .pushNamedAndRemoveUntil(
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

  Widget buildSectionTitle(
      String title) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
          vertical: 12),
      child: Align(
        alignment:
        Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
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