import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:admin_app/utils/constants.dart';
import 'package:admin_app/core/widgets/fade_in_list_item.dart';
import 'package:admin_app/features/admin/screens/student_list_screen.dart';
import 'package:admin_app/features/admin/screens/teacher_attendance_screen.dart';
import 'package:admin_app/features/admin/screens/teacher_list_screen.dart';
import 'package:admin_app/features/admin/screens/class_management_screen.dart';
import 'package:admin_app/features/admin/screens/edit_timetable_screen.dart';
import 'package:admin_app/features/admin/screens/send_notices_screen.dart';
import 'package:admin_app/features/admin/screens/reports_dashboard_screen.dart';
import 'package:admin_app/screens/login_screen.dart'; // Import LoginScreen
import 'package:admin_app/screens/profile_screen.dart'; // Import ProfileScreen
import 'package:admin_app/core/services/auth_service.dart';
import 'package:admin_app/features/admin/screens/bulk_import_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTime? _lastPressedAt;
  int _studentCount = 0;
  bool _isLoadingStats = true;
  String _adminName = 'Admin User'; // Default until fetched

  @override
  void initState() {
    super.initState();
    _fetchDashboardStats();
    _fetchAdminProfile();
  }

  Future<void> _fetchAdminProfile() async {
    try {
      final token = await AuthService().getToken();
      if (token == null) return;
      final url = Uri.parse('${ApiConstants.baseUrl}/profile');
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (mounted) setState(() => _adminName = data['name'] ?? 'Admin User');
      }
    } catch (e) {
      // ignore
    }
  }

  Future<void> _fetchDashboardStats() async {
    try {
      final token = await AuthService().getToken();
      if (token == null) {
        setState(() => _isLoadingStats = false);
        return;
      }

      final url = Uri.parse('${ApiConstants.baseUrl}/students');
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _studentCount = data.length;
          _isLoadingStats = false;
        });
      } else {
        setState(() => _isLoadingStats = false);
      }
    } catch (e) {
      setState(() => _isLoadingStats = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) return;
        final now = DateTime.now();
        final maxDuration = const Duration(seconds: 2);
        final isWarning =
            _lastPressedAt == null ||
            now.difference(_lastPressedAt!) > maxDuration;

        if (isWarning) {
          _lastPressedAt = DateTime.now();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Press back again to exit'),
              duration: Duration(seconds: 2),
            ),
          );
        } else {
          const platform = MethodChannel('com.school.backend/appRetain');
          try {
            platform.invokeMethod('sendToBackground');
          } catch (e) {
            SystemNavigator.pop();
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text(
            'Admin Dashboard',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: AppColors.primary,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                await AuthService().logout();
                if (!context.mounted) return;
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: AppColors.primary),
                accountName: Text(
                  _adminName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                accountEmail: const Text('admin@school.edu'),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 40, color: AppColors.primary),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('My Profile'),
                onTap: () {
                  Navigator.pop(context); // close drawer
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Students'),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const StudentListScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.school),
                title: const Text('Teachers'),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const TeacherListScreen(),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () async {
                  await AuthService().logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Overview', style: AppTextStyles.heading2),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: FadeInListItem(
                      index: 0,
                      child: _buildStatCard(
                        'Total Students',
                        _isLoadingStats ? '...' : '$_studentCount',
                        Icons.people,
                        Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FadeInListItem(
                      index: 1,
                      child: _buildStatCard(
                        'Teachers Present',
                        '0/0',
                        Icons.school,
                        Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // New Headcount Card
              FadeInListItem(
                index: 2,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Student Demographics',
                        style: AppTextStyles.heading2.copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 3. Academic Management
              FadeInListItem(
                index: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Academic Management', style: AppTextStyles.heading2),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildActionCard(
                            context,
                            'Manage Classes',
                            Icons.meeting_room,
                            Colors.orange,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ClassManagementScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildActionCard(
                            context,
                            'Manage Timetable',
                            Icons.calendar_today,
                            Colors.teal,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const EditTimetableScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FadeInListItem(
                index: 4,
                child: Text('Quick Actions', style: AppTextStyles.heading2),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
                children: [
                  FadeInListItem(
                    index: 5,
                    child: _buildActionCard(
                      context,
                      'Manage Fees',
                      Icons.payment,
                      AppColors.primary,
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const StudentListScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  FadeInListItem(
                    index: 6,
                    child: _buildActionCard(
                      context,
                      'Mark Attendance',
                      Icons.edit_calendar,
                      AppColors.secondary,
                      () {
                        // Reverting to "Mark Attendance" as per user request
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                const TeacherAttendanceScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  FadeInListItem(
                    index: 7,
                    child: _buildActionCard(
                      context,
                      'Send Notices',
                      Icons.message,
                      Colors.orange,
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const SendNoticesScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  FadeInListItem(
                    index: 8,
                    child: _buildActionCard(
                      context,
                      'View Reports',
                      Icons.bar_chart,
                      Colors.purple,
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                const ReportsDashboardScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  FadeInListItem(
                    index: 9,
                    child: _buildActionCard(
                      context,
                      'Bulk Import',
                      Icons.upload_file,
                      Colors.indigo,
                      () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const BulkImportScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 12),
          Text(value, style: AppTextStyles.heading2.copyWith(fontSize: 28)),
          const SizedBox(height: 4),
          Text(title, style: AppTextStyles.body.copyWith(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildGenderStat(
    String label,
    String count,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 4),
        Text(count, style: AppTextStyles.heading2.copyWith(fontSize: 20)),
        Text(label, style: AppTextStyles.body),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 4,
      shadowColor: Colors.black12,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color.withOpacity(0.1),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 12),
              Text(title, style: AppTextStyles.heading2.copyWith(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
