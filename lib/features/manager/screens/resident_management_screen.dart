import 'package:flutter/material.dart';
import 'package:apartment_hub/features/manager/widgets/manager_bottom_nav.dart';
class ResidentManagementScreen extends StatefulWidget {
  const ResidentManagementScreen({super.key});

  @override
  State<ResidentManagementScreen> createState() =>
      _ResidentManagementScreenState();
}

class _ResidentManagementScreenState
    extends State<ResidentManagementScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String searchQuery = '';
  String filterStatus = 'active';

  final List<Map<String, dynamic>> residents = [
    {
      "name": "Mohan J",
      "flat": "A101",
      "mobile": "+91 98765 43210",
      "email": "mohan@example.com",
      "type": "owner",
      "status": "active",
    },
    {
      "name": "Priya Sharma",
      "flat": "A201",
      "mobile": "+91 98765 43211",
      "email": "priya@example.com",
      "type": "owner",
      "status": "active",
    },
    {
      "name": "Rajesh Patel",
      "flat": "B102",
      "mobile": "+91 98765 43212",
      "email": "rajesh@example.com",
      "type": "tenant",
      "status": "active",
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredResidents {
    return residents.where((resident) {
      final matchesSearch =
          resident["name"]
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
              resident["flat"]
                  .toString()
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase());

      bool matchesFilter = true;

      switch (filterStatus) {
        case "active":
          matchesFilter = resident["status"] == "active";
          break;
        case "inactive":
          matchesFilter = resident["status"] == "inactive";
          break;
        case "owners":
          matchesFilter = resident["type"] == "owner";
          break;
        case "tenants":
          matchesFilter = resident["type"] == "tenant";
          break;
      }

      return matchesSearch && matchesFilter;
    }).toList();
  }

  void _editResident(Map<String, dynamic> resident) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Edit ${resident["name"]}',
        ),
      ),
    );
  }

  Future<void> _deactivateResident(
      Map<String, dynamic> resident,
      ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Deactivate Resident'),
          content: Text(
            'Deactivate ${resident["name"]}?',
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pop(context, true),
              child: const Text('Deactivate'),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${resident["name"]} deactivated',
          ),
        ),
      );
    }
  }

  Widget _buildFilterChip(String status) {
    final selected = filterStatus == status;

    return GestureDetector(
      onTap: () {
        setState(() {
          filterStatus = status;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF6C5CE7)
              : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: selected
              ? null
              : Border.all(
            color: const Color(0xFFE5E7EB),
          ),
        ),
        child: Text(
          '${status[0].toUpperCase()}${status.substring(1)}',
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF6B7280),
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildResidentCard(
      Map<String, dynamic> resident,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C5CE7),
                      Color(0xFF5B4CD4),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    resident["name"][0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            resident["name"],
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF1F2937),
                              fontSize: 16,
                              fontWeight:
                              FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration:
                          BoxDecoration(
                            color: const Color(
                                0xFFEEF2FF),
                            borderRadius:
                            BorderRadius
                                .circular(
                                8),
                          ),
                          child: Text(
                            '${resident["type"][0].toUpperCase()}${resident["type"].substring(1)}',
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6C5CE7),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Flat ${resident["flat"]}',
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 12,
                          color: Color(
                              0xFF9CA3AF),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            resident["mobile"],
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.email,
                          size: 12,
                          color: Color(
                              0xFF9CA3AF),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            resident["email"],
                            style:
                            const TextStyle(
                              color: Color(
                                  0xFF6B7280),
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/resident-details',
                    );
                  },
                  icon: const Icon(
                    Icons.visibility,
                    size: 18,
                  ),
                  label: const Text('View'),
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFFEEF2FF),
                    foregroundColor:
                    const Color(0xFF6C5CE7),
                    elevation: 0,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          10),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                decoration: BoxDecoration(
                  color:
                  const Color(0xFFD1FAE5),
                  borderRadius:
                  BorderRadius.circular(10),
                ),
                child: IconButton(
                  onPressed: () =>
                      _editResident(resident),
                  icon: const Icon(
                    Icons.edit,
                    color: Color(0xFF10B981),
                    size: 20,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                decoration: BoxDecoration(
                  color:
                  const Color(0xFFFEE2E2),
                  borderRadius:
                  BorderRadius.circular(10),
                ),
                child: IconButton(
                  onPressed: () =>
                      _deactivateResident(
                          resident),
                  icon: const Icon(
                    Icons.cancel_outlined,
                    color: Color(0xFFEF4444),
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),

      floatingActionButton:
      FloatingActionButton(
        backgroundColor:
        const Color(0xFF6C5CE7),
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/invite-resident',
          );
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(bottom: 100),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  24,
                  12,
                  24,
                  24,
                ),

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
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
                    TextButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white70,
                      ),
                      label: const Text(
                        'Back',
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Residents',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Manage all residents',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

              ),

              Transform.translate(
                offset: const Offset(0, -12),
                child: Column(
                  children: [
                    Padding(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 24,
                      ),
                      child: Container(
                        padding:
                        const EdgeInsets
                            .all(16),
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius
                              .circular(
                              12),
                          border: Border.all(
                            color: const Color(
                                0xFFE5E7EB),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.search,
                              color: Color(
                                  0xFF9CA3AF),
                            ),
                            const SizedBox(
                                width: 8),
                            Expanded(
                              child: TextField(
                                controller:
                                _searchController,
                                decoration:
                                const InputDecoration(
                                  hintText:
                                  'Search residents...',
                                  border:
                                  InputBorder
                                      .none,
                                  isDense:
                                  true,
                                ),
                                onChanged:
                                    (value) {
                                  setState(() {
                                    searchQuery =
                                        value;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      height: 44,
                      child: ListView(
                        scrollDirection:
                        Axis.horizontal,
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 24,
                        ),
                        children: [
                          _buildFilterChip(
                              'active'),
                          const SizedBox(
                              width: 8),
                          _buildFilterChip(
                              'inactive'),
                          const SizedBox(
                              width: 8),
                          _buildFilterChip(
                              'owners'),
                          const SizedBox(
                              width: 8),
                          _buildFilterChip(
                              'tenants'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 24,
                      ),
                      child: Column(
                        children:
                        filteredResidents
                            .map(
                              (resident) =>
                              Padding(
                                padding:
                                const EdgeInsets.only(
                                    bottom:
                                    12),
                                child:
                                _buildResidentCard(
                                  resident,
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const ManagerBottomNav(
        currentIndex: 1,
      ),
    );
  }
}