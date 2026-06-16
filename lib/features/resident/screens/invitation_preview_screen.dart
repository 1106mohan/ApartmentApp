import 'package:flutter/material.dart';

class InvitationPreviewScreen extends StatefulWidget {
  const InvitationPreviewScreen({super.key});

  @override
  State<InvitationPreviewScreen> createState() =>
      _InvitationPreviewScreenState();
}

class _InvitationPreviewScreenState
    extends State<InvitationPreviewScreen> {
  void _sendInvitations(
      Map<String, dynamic>? invitationData) {
    final int count =
        (invitationData?['selectedFlats']
        as List?)
            ?.length ??
            0;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Invitations sent to $count flats',
        ),
      ),
    );

    Navigator.pushNamed(
      context,
      '/sent-invitations',
      arguments: invitationData,
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? invitationData =
    ModalRoute.of(context)
        ?.settings
        .arguments
    as Map<String, dynamic>?;

    final List<dynamic> selectedFlats =
        invitationData?['selectedFlats'] ??
            [];

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.fromLTRB(
                  24,
                  24,
                  24,
                  24,
                ),
                decoration:
                const BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
                    colors: [
                      Color(
                          0xFF6C5CE7),
                      Color(
                          0xFF5B4CD4),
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
                            context);
                      },
                      child: const Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white70,
                            size: 20,
                          ),
                          SizedBox(
                              width: 8),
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
                    const SizedBox(
                        height: 24),
                    const Text(
                      'Invitation Preview',
                      style: TextStyle(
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
                      'Review before sending',
                      style: TextStyle(
                        color: Colors
                            .white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Event Information
              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.all(
                      24),
                  decoration:
                  BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(
                        16),
                    border:
                    Border.all(
                      color:
                      const Color(
                          0xFFE5E7EB),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color:
                        Color.fromRGBO(
                            0,
                            0,
                            0,
                            0.08),
                        blurRadius: 12,
                        offset:
                        Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      const Text(
                        'Event Information',
                        style:
                        TextStyle(
                          color: Color(
                              0xFF1F2937),
                          fontSize: 20,
                          fontWeight:
                          FontWeight
                              .w600,
                        ),
                      ),
                      const SizedBox(
                          height: 20),

                      _textSection(
                        'Event Name',
                        invitationData?[
                        'eventName'] ??
                            'Event',
                      ),

                      const SizedBox(
                          height: 16),

                      _infoRow(
                        Icons
                            .calendar_month,
                        'Date',
                        invitationData?[
                        'eventDate']
                            ?.toString() ??
                            '',
                      ),

                      const SizedBox(
                          height: 16),

                      _infoRow(
                        Icons
                            .access_time,
                        'Time',
                        invitationData?[
                        'eventTime']
                            ?.toString() ??
                            '',
                      ),

                      const SizedBox(
                          height: 16),

                      _infoRow(
                        Icons.location_on,
                        'Venue',
                        invitationData?[
                        'venue']
                            ?.toString() ??
                            '',
                      ),

                      if ((invitationData?[
                      'description'] ??
                          '')
                          .toString()
                          .isNotEmpty)
                        ...[
                          const SizedBox(
                              height:
                              16),
                          _textSection(
                            'Description',
                            invitationData![
                            'description'],
                          ),
                        ],

                      if ((invitationData?[
                      'maxGuests'] ??
                          '')
                          .toString()
                          .isNotEmpty)
                        ...[
                          const SizedBox(
                              height:
                              16),
                          _infoRow(
                            Icons.groups,
                            'Maximum Guests',
                            invitationData![
                            'maxGuests']
                                .toString(),
                          ),
                        ],
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Invited Flats
              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.all(
                      24),
                  decoration:
                  BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(
                        16),
                    border:
                    Border.all(
                      color:
                      const Color(
                          0xFFE5E7EB),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color:
                        Color.fromRGBO(
                            0,
                            0,
                            0,
                            0.08),
                        blurRadius: 12,
                        offset:
                        Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,
                        children: [
                          const Text(
                            'Invited Flats',
                            style:
                            TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize: 20,
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                          Text(
                            '${selectedFlats.length} Flats',
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontWeight:
                              FontWeight
                                  .w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                          height: 16),

                      GridView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        itemCount:
                        selectedFlats
                            .length >
                            12
                            ? 12
                            : selectedFlats
                            .length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                          4,
                          crossAxisSpacing:
                          8,
                          mainAxisSpacing:
                          8,
                          childAspectRatio:
                          2.0,
                        ),
                        itemBuilder:
                            (
                            context,
                            index,
                            ) {
                          return Container(
                            alignment:
                            Alignment
                                .center,
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFEEF2FF),
                              borderRadius:
                              BorderRadius.circular(
                                  8),
                            ),
                            child: Text(
                              selectedFlats[
                              index]
                                  .toString(),
                              style:
                              const TextStyle(
                                color: Color(
                                    0xFF6C5CE7),
                                fontSize:
                                12,
                                fontWeight:
                                FontWeight
                                    .w500,
                              ),
                            ),
                          );
                        },
                      ),

                      if (selectedFlats
                          .length >
                          12)
                        Padding(
                          padding:
                          const EdgeInsets
                              .only(
                              top:
                              12),
                          child: Text(
                            '+${selectedFlats.length - 12} more flats',
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize:
                              13,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Buttons
              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child:
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(
                              context);
                        },
                        icon: const Icon(
                          Icons.edit,
                        ),
                        label: const Text(
                          'Edit Invitees',
                        ),
                        style:
                        OutlinedButton
                            .styleFrom(
                          foregroundColor:
                          const Color(
                              0xFF6C5CE7),
                          side:
                          const BorderSide(
                            color: Color(
                                0xFF6C5CE7),
                            width: 2,
                          ),
                          padding:
                          const EdgeInsets.symmetric(
                              vertical:
                              16),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                        width: 12),
                    Expanded(
                      child:
                      ElevatedButton(
                        onPressed: () =>
                            _sendInvitations(
                                invitationData),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          const Color(
                              0xFF6C5CE7),
                          elevation: 8,
                          shadowColor:
                          const Color(
                              0x336C5CE7),
                          padding:
                          const EdgeInsets.symmetric(
                              vertical:
                              16),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(
                                12),
                          ),
                        ),
                        child:
                        const Text(
                          'Send Invitations',
                          style:
                          TextStyle(
                            color: Colors
                                .white,
                            fontWeight:
                            FontWeight
                                .w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textSection(
      String title,
      String value,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          color:
          const Color(0xFF6C5CE7),
          size: 20,
        ),
        const SizedBox(width: 10),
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
                  color: Color(
                      0xFF6B7280),
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style:
                const TextStyle(
                  color: Color(
                      0xFF1F2937),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}