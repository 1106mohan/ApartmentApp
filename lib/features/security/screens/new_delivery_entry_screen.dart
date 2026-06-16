import 'package:flutter/material.dart';

class DeliveryPartner {
  final String value;
  final String label;

  const DeliveryPartner({
    required this.value,
    required this.label,
  });
}

class NewDeliveryEntryScreen extends StatefulWidget {
  const NewDeliveryEntryScreen({super.key});

  @override
  State<NewDeliveryEntryScreen> createState() =>
      _NewDeliveryEntryScreenState();
}

class _NewDeliveryEntryScreenState
    extends State<NewDeliveryEntryScreen> {
  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController deliveryPersonController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  final TextEditingController flatNumberController =
  TextEditingController();

  final TextEditingController packageTypeController =
  TextEditingController();

  String selectedPartner = 'amazon';

  final List<DeliveryPartner> partners = const [
    DeliveryPartner(
      value: 'amazon',
      label: 'Amazon',
    ),
    DeliveryPartner(
      value: 'flipkart',
      label: 'Flipkart',
    ),
    DeliveryPartner(
      value: 'swiggy',
      label: 'Swiggy',
    ),
    DeliveryPartner(
      value: 'zomato',
      label: 'Zomato',
    ),
    DeliveryPartner(
      value: 'dunzo',
      label: 'Dunzo',
    ),
    DeliveryPartner(
      value: 'other',
      label: 'Other',
    ),
  ];

  @override
  void dispose() {
    deliveryPersonController.dispose();
    mobileController.dispose();
    flatNumberController.dispose();
    packageTypeController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Delivery recorded and resident notified',
        ),
      ),
    );

    Future.delayed(
      const Duration(milliseconds: 500),
          () {
        if (mounted) {
          Navigator.pop(context);
        }
      },
    );
  }

  void _notifyResident() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Resident notified via SMS',
        ),
      ),
    );
  }

  Widget _buildCard({
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(12),
        border: Border.all(
          color: const Color(
            0xFFE5E7EB,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  InputDecoration _inputDecoration(
      String hint,
      ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF9CA3AF),
      ),
      border: InputBorder.none,
      isDense: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  16,
                  24,
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end: Alignment
                        .bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(
                          context,
                        );
                      },
                      borderRadius:
                      BorderRadius.circular(
                        8,
                      ),
                      child: const Padding(
                        padding:
                        EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.arrow_back,
                              color:
                              Colors.white70,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Back',
                              style: TextStyle(
                                color: Colors
                                    .white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    const Text(
                      'Delivery Entry',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      'Record delivery details',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child:
                SingleChildScrollView(
                  padding:
                  const EdgeInsets.all(
                    24,
                  ),
                  child: Column(
                    children: [
                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Delivery Partner *',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                14,
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xFFF8F9FD,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                  8,
                                ),
                                border:
                                Border.all(
                                  color:
                                  const Color(
                                    0xFFE5E7EB,
                                  ),
                                ),
                              ),
                              child:
                              DropdownButtonHideUnderline(
                                child:
                                DropdownButton<
                                    String>(
                                  value:
                                  selectedPartner,
                                  isExpanded:
                                  true,
                                  onChanged:
                                      (
                                      value,
                                      ) {
                                    setState(
                                          () {
                                        selectedPartner =
                                        value!;
                                      },
                                    );
                                  },
                                  items:
                                  partners.map(
                                        (
                                        partner,
                                        ) {
                                      return DropdownMenuItem<
                                          String>(
                                        value:
                                        partner.value,
                                        child:
                                        Text(
                                          partner
                                              .label,
                                        ),
                                      );
                                    },
                                  ).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Delivery Person Name *',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                14,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.person,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                  size: 20,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child:
                                  TextFormField(
                                    controller:
                                    deliveryPersonController,
                                    decoration:
                                    _inputDecoration(
                                      'Enter delivery person name',
                                    ),
                                    validator:
                                        (
                                        value,
                                        ) {
                                      if (value ==
                                          null ||
                                          value
                                              .trim()
                                              .isEmpty) {
                                        return 'Delivery person name is required';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Mobile Number *',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                14,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.phone,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                  size: 20,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child:
                                  TextFormField(
                                    controller:
                                    mobileController,
                                    keyboardType:
                                    TextInputType.phone,
                                    decoration:
                                    _inputDecoration(
                                      'Enter mobile number',
                                    ),
                                    validator:
                                        (
                                        value,
                                        ) {
                                      if (value ==
                                          null ||
                                          value
                                              .trim()
                                              .isEmpty) {
                                        return 'Mobile number is required';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Flat Number *',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                14,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            TextFormField(
                              controller:
                              flatNumberController,
                              decoration:
                              InputDecoration(
                                hintText:
                                'e.g., A101',
                                filled: true,
                                fillColor:
                                const Color(
                                  0xFFF8F9FD,
                                ),
                                border:
                                OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(
                                    8,
                                  ),
                                  borderSide:
                                  const BorderSide(
                                    color:
                                    Color(
                                      0xFFE5E7EB,
                                    ),
                                  ),
                                ),
                              ),
                              validator:
                                  (
                                  value,
                                  ) {
                                if (value ==
                                    null ||
                                    value
                                        .trim()
                                        .isEmpty) {
                                  return 'Flat number is required';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _buildCard(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            const Text(
                              'Package Type',
                              style:
                              TextStyle(
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                                fontSize:
                                14,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.inventory_2_outlined,
                                  color:
                                  Color(
                                    0xFF9CA3AF,
                                  ),
                                  size: 20,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child:
                                  TextFormField(
                                    controller:
                                    packageTypeController,
                                    decoration:
                                    _inputDecoration(
                                      'e.g., Small box, envelope',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        ElevatedButton(
                          onPressed:
                          _submitForm,
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(
                              0xFF6C5CE7,
                            ),
                            foregroundColor:
                            Colors.white,
                            elevation:
                            8,
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              16,
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
                          ),
                          child:
                          const Text(
                            'Submit',
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        child:
                        OutlinedButton(
                          onPressed:
                          _notifyResident,
                          style:
                          OutlinedButton.styleFrom(
                            foregroundColor:
                            const Color(
                              0xFF10B981,
                            ),
                            side:
                            const BorderSide(
                              color:
                              Color(
                                0xFF10B981,
                              ),
                              width: 2,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              vertical:
                              14,
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
                          ),
                          child:
                          const Text(
                            'Notify Resident',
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
}