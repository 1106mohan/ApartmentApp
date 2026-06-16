import 'package:flutter/material.dart';

class VisitorDetailsScreen extends StatefulWidget {
  const VisitorDetailsScreen({super.key});

  @override
  State<VisitorDetailsScreen> createState() =>
      _VisitorDetailsScreenState();
}

class _VisitorDetailsScreenState
    extends State<VisitorDetailsScreen> {
  Map<String, dynamic> _getStatusData(
      String status,
      ) {
    switch (status.toLowerCase()) {
      case 'approved':
        return {
          'background':
          const Color(0xFFD1FAE5),
          'textColor':
          const Color(0xFF065F46),
          'label': 'Approved',
        };

      case 'pending':
        return {
          'background':
          const Color(0xFFFEF3C7),
          'textColor':
          const Color(0xFF92400E),
          'label': 'Pending',
        };

      case 'rejected':
        return {
          'background':
          const Color(0xFFFEE2E2),
          'textColor':
          const Color(0xFF991B1B),
          'label': 'Rejected',
        };

      default:
        return {
          'background':
          const Color(0xFFF3F4F6),
          'textColor':
          const Color(0xFF6B7280),
          'label': 'Unknown',
        };
    }
  }

  void _refreshStatus() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Status refreshed',
        ),
      ),
    );

    setState(() {});
  }

  void _callResident() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Calling resident...',
        ),
      ),
    );
  }

  void _callManager() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Calling manager...',
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(
              0xFFEEF2FF,
            ),
            borderRadius:
            BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 20,
            color: const Color(
              0xFF6C5CE7,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color:
                  Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color:
                  Color(0xFF1F2937),
                  fontSize: 15,
                  fontWeight:
                  FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
    bool filled = false,
  }) {
    if (filled) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Text(title),
          style:
          ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor:
            Colors.white,
            elevation: 8,
            shadowColor:
            color.withOpacity(0.4),
            padding:
            const EdgeInsets.symmetric(
              vertical: 16,
            ),
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                12,
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(title),
        style:
        OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(
            color: color,
            width: 2,
          ),
          padding:
          const EdgeInsets.symmetric(
            vertical: 16,
          ),
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              12,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final arguments =
    ModalRoute.of(context)
        ?.settings
        .arguments
    as Map<String, dynamic>?;

    final String visitorName =
        arguments?['name'] ??
            'Rajesh Kumar';

    final String visitorFlat =
        arguments?['flat'] ??
            'A101';

    final String visitorPurpose =
        arguments?['purpose'] ??
            'Guest';

    final String visitorStatus =
        arguments?['status'] ??
            'pending';

    final status =
    _getStatusData(visitorStatus);

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  96,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment
                        .bottomRight,
                    colors: [
                      Color(
                        0xFF6C5CE7,
                      ),
                      Color(
                        0xFF5B4CD4,
                      ),
                    ],
                  ),
                  borderRadius:
                  BorderRadius.only(
                    bottomLeft:
                    Radius.circular(
                      24,
                    ),
                    bottomRight:
                    Radius.circular(
                      24,
                    ),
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
                      child:
                      const Padding(
                        padding:
                        EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize:
                          MainAxisSize
                              .min,
                          children: [
                            Icon(
                              Icons
                                  .arrow_back,
                              color: Colors
                                  .white70,
                              size: 20,
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Text(
                              'Back',
                              style:
                              TextStyle(
                                color: Colors
                                    .white70,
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
                      'Visitor Details',
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight
                            .w700,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      'Complete visitor information',
                      style:
                      TextStyle(
                        color:
                        Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Transform.translate(
                offset: const Offset(
                  0,
                  -64,
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      Container(
                        width:
                        double.infinity,
                        padding:
                        const EdgeInsets.all(
                          24,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                            16,
                          ),
                          border:
                          Border.all(
                            color:
                            const Color(
                              0xFFE5E7EB,
                            ),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color:
                              Color(
                                0x14000000,
                              ),
                              blurRadius:
                              12,
                              offset:
                              Offset(
                                0,
                                4,
                              ),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 96,
                              height: 96,
                              decoration:
                              const BoxDecoration(
                                color:
                                Color(
                                  0xFFEEF2FF,
                                ),
                                shape:
                                BoxShape.circle,
                              ),
                              child:
                              const Icon(
                                Icons.person,
                                size: 48,
                                color:
                                Color(
                                  0xFF6C5CE7,
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            Text(
                              visitorName,
                              style:
                              const TextStyle(
                                fontSize:
                                22,
                                fontWeight:
                                FontWeight
                                    .w700,
                                color:
                                Color(
                                  0xFF1F2937,
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                                vertical:
                                6,
                              ),
                              decoration:
                              BoxDecoration(
                                color: status[
                                'background'],
                                borderRadius:
                                BorderRadius.circular(
                                  8,
                                ),
                              ),
                              child:
                              Text(
                                status[
                                'label'],
                                style:
                                TextStyle(
                                  color: status[
                                  'textColor'],
                                  fontSize:
                                  12,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 24,
                            ),

                            _buildInfoRow(
                              icon:
                              Icons.phone,
                              title:
                              'Mobile',
                              value:
                              '+91 98765 43210',
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _buildInfoRow(
                              icon:
                              Icons.description,
                              title:
                              'Purpose',
                              value:
                              visitorPurpose,
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _buildInfoRow(
                              icon:
                              Icons.location_on,
                              title:
                              'Block',
                              value:
                              'Block A',
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _buildInfoRow(
                              icon:
                              Icons.home,
                              title:
                              'Flat Number',
                              value:
                              visitorFlat,
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            _buildInfoRow(
                              icon:
                              Icons.person,
                              title:
                              'Resident Name',
                              value:
                              'Mohan Kumar',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      _actionButton(
                        title:
                        'Refresh Status',
                        icon:
                        Icons.refresh,
                        color:
                        const Color(
                          0xFF6C5CE7,
                        ),
                        filled: true,
                        onTap:
                        _refreshStatus,
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      _actionButton(
                        title:
                        'Call Resident',
                        icon:
                        Icons.call,
                        color:
                        const Color(
                          0xFF10B981,
                        ),
                        onTap:
                        _callResident,
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      _actionButton(
                        title:
                        'Call Manager',
                        icon:
                        Icons.call,
                        color:
                        const Color(
                          0xFF6C5CE7,
                        ),
                        onTap:
                        _callManager,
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