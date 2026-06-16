import 'package:flutter/material.dart';

enum VendorApprovalStatus {
  pending,
  approved,
  rejected,
}

class VendorApprovalStatusScreen extends StatelessWidget {
  const VendorApprovalStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {

    /// API Value Later
    const status =
        VendorApprovalStatus.pending;

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      appBar: AppBar(
        backgroundColor:
        const Color(0xFF6C5CE7),
        foregroundColor:
        Colors.white,
        title:
        const Text("Approval Status"),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            /// STATUS CARD
            Container(
              padding:
              const EdgeInsets.all(
                  20),

              decoration:
              BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius
                    .circular(20),
                border: Border.all(
                  color:
                  const Color(
                      0xFFE5E7EB),
                ),
              ),

              child: Column(
                children: [

                  CircleAvatar(
                    radius: 40,
                    backgroundColor:
                    status ==
                        VendorApprovalStatus
                            .approved
                        ? const Color(
                        0xFFD1FAE5)
                        : status ==
                        VendorApprovalStatus
                            .rejected
                        ? const Color(
                        0xFFFEE2E2)
                        : const Color(
                        0xFFFEF3C7),

                    child: Icon(
                      status ==
                          VendorApprovalStatus
                              .approved
                          ? Icons
                          .check_circle
                          : status ==
                          VendorApprovalStatus
                              .rejected
                          ? Icons
                          .cancel
                          : Icons
                          .access_time,

                      size: 40,

                      color: status ==
                          VendorApprovalStatus
                              .approved
                          ? Colors.green
                          : status ==
                          VendorApprovalStatus
                              .rejected
                          ? Colors.red
                          : Colors.orange,
                    ),
                  ),

                  const SizedBox(
                      height: 15),

                  Text(
                    status ==
                        VendorApprovalStatus
                            .approved
                        ? "Registration Approved"
                        : status ==
                        VendorApprovalStatus
                            .rejected
                        ? "Registration Rejected"
                        : "Pending Approval",

                    style:
                    const TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Text(
                    status ==
                        VendorApprovalStatus
                            .approved
                        ? "Your vendor profile has been approved."
                        : status ==
                        VendorApprovalStatus
                            .rejected
                        ? "Your registration was not approved."
                        : "Your registration is currently under review.",

                    textAlign:
                    TextAlign.center,

                    style:
                    const TextStyle(
                      color: Color(
                          0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// TIMELINE
            buildCard(
              title:
              "Registration Timeline",
              child: Column(
                children: [

                  timelineItem(
                    true,
                    "Registration Submitted",
                  ),

                  timelineItem(
                    status !=
                        VendorApprovalStatus
                            .pending,
                    "Under Review",
                  ),

                  timelineItem(
                    status ==
                        VendorApprovalStatus
                            .approved ||
                        status ==
                            VendorApprovalStatus
                                .rejected,
                    status ==
                        VendorApprovalStatus
                            .rejected
                        ? "Rejected"
                        : "Approved",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// DETAILS
            buildCard(
              title:
              "Registration Details",

              child: const Column(
                children: [

                  ListTile(
                    leading:
                    Icon(Icons.person),
                    title:
                    Text("Vendor Name"),
                    subtitle:
                    Text("Ravi Kumar"),
                  ),

                  ListTile(
                    leading: Icon(
                        Icons.handyman),
                    title: Text(
                        "Service Category"),
                    subtitle:
                    Text("Plumber"),
                  ),

                  ListTile(
                    leading:
                    Icon(Icons.email),
                    title:
                    Text("Email"),
                    subtitle: Text(
                      "vendor@email.com",
                    ),
                  ),

                  ListTile(
                    leading:
                    Icon(Icons.phone),
                    title:
                    Text("Mobile"),
                    subtitle: Text(
                      "+91 98765 43210",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (status ==
                VendorApprovalStatus
                    .approved)
              SizedBox(
                width:
                double.infinity,
                height: 55,
                child:
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                          (route) =>
                      false,
                    );
                  },
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    Colors.green,
                    foregroundColor:
                    Colors.white,
                  ),
                  child: const Text(
                    "Continue To Login",
                  ),
                ),
              ),

            if (status ==
                VendorApprovalStatus
                    .rejected)
              SizedBox(
                width:
                double.infinity,
                height: 55,
                child:
                ElevatedButton(
                  onPressed: () {},
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    const Color(
                        0xFF6C5CE7),
                    foregroundColor:
                    Colors.white,
                  ),
                  child: const Text(
                    "Contact Support",
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget timelineItem(
      bool completed,
      String title) {
    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 14),
      child: Row(
        children: [

          CircleAvatar(
            radius: 12,
            backgroundColor:
            completed
                ? Colors.green
                : Colors.grey[300],

            child: completed
                ? const Icon(
              Icons.check,
              size: 14,
              color:
              Colors.white,
            )
                : null,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(title),
          ),
        ],
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
            20),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style:
            const TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          child,
        ],
      ),
    );
  }
}