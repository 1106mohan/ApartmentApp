import 'package:flutter/material.dart';

enum ApprovalStatus {
  pending,
  approved,
  rejected,
}

class ApartmentApprovalStatusScreen
    extends StatelessWidget {
  const ApartmentApprovalStatusScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    /// Later this will come from API
    const status =
        ApprovalStatus.pending;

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
                BoxDecoration(
                  gradient:
                  LinearGradient(
                    colors:
                    status ==
                        ApprovalStatus
                            .approved
                        ? [
                      const Color(
                          0xFF10B981),
                      const Color(
                          0xFF059669),
                    ]
                        : status ==
                        ApprovalStatus
                            .rejected
                        ? [
                      const Color(
                          0xFFEF4444),
                      const Color(
                          0xFFDC2626),
                    ]
                        : [
                      const Color(
                          0xFF6C5CE7),
                      const Color(
                          0xFF5B4CD4),
                    ],
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [

                    IconButton(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color:
                        Colors.white,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    const Text(
                      "Approval Status",
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 6),

                    const Text(
                      "Track your application",
                      style:
                      TextStyle(
                        color:
                        Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(
                    20),
                child: Column(
                  children: [

                    /// STATUS CARD
                    buildStatusCard(
                        status),

                    const SizedBox(
                        height: 20),

                    /// TIMELINE
                    buildTimelineCard(
                        status),

                    const SizedBox(
                        height: 20),

                    /// DETAILS
                    buildDetailsCard(),

                    const SizedBox(
                        height: 20),

                    if (status ==
                        ApprovalStatus
                            .approved)
                      SizedBox(
                        width:
                        double.infinity,
                        height: 55,
                        child:
                        ElevatedButton(
                          onPressed:
                              () {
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
                            const Color(
                                0xFF10B981),
                            foregroundColor:
                            Colors.white,
                          ),
                          child:
                          const Text(
                            "Continue To Login",
                          ),
                        ),
                      ),

                    if (status ==
                        ApprovalStatus
                            .rejected)
                      SizedBox(
                        width:
                        double.infinity,
                        height: 55,
                        child:
                        ElevatedButton(
                          onPressed:
                              () {},
                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            const Color(
                                0xFF6C5CE7),
                            foregroundColor:
                            Colors.white,
                          ),
                          child:
                          const Text(
                            "Contact Support",
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStatusCard(
      ApprovalStatus status) {

    IconData icon;
    Color iconColor;
    Color bgColor;
    String title;
    String subtitle;

    switch (status) {
      case ApprovalStatus.approved:
        icon = Icons.check_circle;
        iconColor =
        const Color(0xFF10B981);
        bgColor =
        const Color(0xFFD1FAE5);
        title =
        "Application Approved";
        subtitle =
        "Your apartment has been approved";
        break;

      case ApprovalStatus.rejected:
        icon = Icons.cancel;
        iconColor =
        const Color(0xFFEF4444);
        bgColor =
        const Color(0xFFFEE2E2);
        title =
        "Application Rejected";
        subtitle =
        "Application not approved";
        break;

      default:
        icon = Icons.access_time;
        iconColor =
        const Color(0xFFF59E0B);
        bgColor =
        const Color(0xFFFEF3C7);
        title =
        "Pending Approval";
        subtitle =
        "Application under review";
    }

    return Container(
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [

          Container(
            width: 70,
            height: 70,
            decoration:
            BoxDecoration(
              color: bgColor,
              shape:
              BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 35,
              color: iconColor,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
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

                const SizedBox(
                    height: 4),

                Text(
                  subtitle,
                  style:
                  const TextStyle(
                    color: Color(
                        0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTimelineCard(
      ApprovalStatus status) {

    return Container(
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          const Text(
            "Application Timeline",
            style: TextStyle(
              fontWeight:
              FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 20),

          buildTimelineItem(
            true,
            "Application Submitted",
            "Today",
          ),

          buildTimelineItem(
            status !=
                ApprovalStatus
                    .pending,
            "Under Review",
            status ==
                ApprovalStatus
                    .pending
                ? ""
                : "Completed",
          ),

          buildTimelineItem(
            status ==
                ApprovalStatus
                    .approved ||
                status ==
                    ApprovalStatus
                        .rejected,
            status ==
                ApprovalStatus
                    .rejected
                ? "Rejected"
                : "Approved",
            "",
          ),
        ],
      ),
    );
  }

  Widget buildTimelineItem(
      bool completed,
      String title,
      String date,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
          bottom: 16),
      child: Row(
        children: [

          CircleAvatar(
            radius: 14,
            backgroundColor:
            completed
                ? Colors.green
                : Colors.grey[300],
            child: completed
                ? const Icon(
              Icons.check,
              size: 16,
              color:
              Colors.white,
            )
                : null,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(title),
                if (date.isNotEmpty)
                  Text(
                    date,
                    style:
                    const TextStyle(
                      fontSize: 12,
                      color: Color(
                          0xFF9CA3AF),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDetailsCard() {
    return Container(
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          const Color(0xFFE5E7EB),
        ),
      ),
      child: const Column(
        children: [

          ListTile(
            leading:
            Icon(Icons.apartment),
            title:
            Text("Apartment Name"),
            subtitle: Text(
              "Green Valley Residency",
            ),
          ),

          ListTile(
            leading:
            Icon(Icons.person),
            title:
            Text("Manager Name"),
            subtitle:
            Text("John Doe"),
          ),

          ListTile(
            leading:
            Icon(Icons.email),
            title: Text("Email"),
            subtitle: Text(
              "manager@email.com",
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
    );
  }
}