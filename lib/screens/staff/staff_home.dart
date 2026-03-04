import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../utils/constants.dart';
import '../auth/login_screen.dart';
import 'tabs/dashboard_tab.dart';
import 'tabs/my_classes_tab.dart';
import 'tabs/attendance_tab.dart';
import 'tabs/exams_marks_tab.dart';
import 'tabs/homework_tab.dart';
import 'tabs/timetable_tab.dart';
import 'tabs/students_tab.dart';
import 'tabs/messages_tab.dart';
import 'tabs/library_tab.dart';
import 'tabs/documents_tab.dart';
import 'tabs/reports_tab.dart';

class StaffHome extends StatefulWidget {
  const StaffHome({super.key});

  @override
  State<StaffHome> createState() => _StaffHomeState();
}

class _StaffHomeState extends State<StaffHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;
  String _userName = '';
  DateTime? _lastPressedAt;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString(AppConstants.keyUserName) ?? 'Teacher';
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final now = DateTime.now();
        if (_lastPressedAt == null ||
            now.difference(_lastPressedAt!) > const Duration(seconds: 2)) {
          _lastPressedAt = now;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Press back again to exit',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              width: 220,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: const Color(0xFF1C2B4E),
            ),
          );
        } else {
          // Final escape
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          leading: IconButton(
            icon: const Icon(Icons.menu_rounded, color: Color(0xFF1C2B4E)),
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          ),
          title: Text(
            _currentIndex == 0
                ? 'Dashboard'
                : _currentIndex == 1
                ? 'My Classes'
                : _currentIndex == 2
                ? 'Attendance'
                : _currentIndex == 3
                ? 'Exams & Marks'
                : _currentIndex == 4
                ? 'Homework'
                : _currentIndex == 5
                ? 'Time Table'
                : _currentIndex == 6
                ? 'Students'
                : _currentIndex == 7
                ? 'Library'
                : _currentIndex == 8
                ? 'Messages'
                : _currentIndex == 9
                ? 'Documents'
                : _currentIndex == 10
                ? 'Reports'
                : _currentIndex == 11
                ? 'Settings'
                : 'Page',
            style: const TextStyle(
              color: Color(0xFF1C2B4E),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xFF1C2B4E),
                  ),
                  onPressed: () {},
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16.0, left: 8.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFF004AAD),
                child: Text(
                  _userName.isNotEmpty ? _userName.split(' ').last[0] : 'T',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
        drawer: _buildDrawer(),
        body: IndexedStack(
          index: _currentIndex,
          children: [
            DashboardTab(userName: _userName),
            const MyClassesTab(),
            const AttendanceTab(),
            const ExamsMarksTab(),
            const HomeworkTab(),
            const TimetableTab(),
            const StudentsTab(),
            const LibraryTab(),
            const MessagesTab(),
            const DocumentsTab(),
            const ReportsTab(),
            _buildPlaceholder('Settings', message: 'Construction is going on'),
          ],
        ),
        bottomNavigationBar: _currentIndex != 8
            ? Container(
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Color(0xFFE2E8F0), width: 1),
                  ),
                ),
                child: BottomNavigationBar(
                  currentIndex: _currentIndex < 5 ? _currentIndex : 0,
                  onTap: (index) => setState(() => _currentIndex = index),
                  selectedItemColor: const Color(0xFF004AAD),
                  unselectedItemColor: const Color(0xFF64748B),
                  showUnselectedLabels: true,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  selectedFontSize: 11,
                  unselectedFontSize: 11,
                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: -0.2,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    letterSpacing: -0.2,
                  ),
                  items: const [
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Icon(Icons.grid_view_rounded),
                      ),
                      label: 'Dashboard',
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Icon(Icons.menu_book_rounded),
                      ),
                      label: 'My Classes',
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Icon(Icons.fact_check_rounded),
                      ),
                      label: 'Attendance',
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Icon(Icons.emoji_events_rounded),
                      ),
                      label: 'Exams & Marks',
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Icon(Icons.edit_rounded),
                      ),
                      label: 'Homework',
                    ),
                  ],
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF004AAD),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/logo.png',
                height: 50,
                width: 50,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 20),
                children: [
                  _drawerItem(0, Icons.grid_view_rounded, 'Dashboard'),
                  _drawerItem(1, Icons.menu_book_rounded, 'My Classes'),
                  _drawerItem(2, Icons.calendar_today_rounded, 'Attendance'),
                  _drawerItem(
                    3,
                    Icons.assignment_turned_in_rounded,
                    'Exams & Marks',
                  ),
                  _drawerItem(4, Icons.edit_note_rounded, 'Homework'),
                  _drawerItem(5, Icons.calendar_month_rounded, 'Timetable'),
                  _drawerItem(6, Icons.people_alt_rounded, 'Students'),
                  _drawerItem(7, Icons.local_library_rounded, 'Library'),
                  _drawerItem(8, Icons.chat_bubble_outline_rounded, 'Messages'),
                  _drawerItem(9, Icons.description_rounded, 'Documents'),
                  _drawerItem(10, Icons.bar_chart_rounded, 'Reports'),
                  _drawerItem(11, Icons.settings_rounded, 'Settings'),
                  const Divider(color: Colors.white24, height: 30),
                  ListTile(
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: Colors.white70,
                      size: 22,
                    ),
                    title: const Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: _logout,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(int index, IconData icon, String title) {
    bool isSelected = _currentIndex == index;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 15,
        ),
      ),
      onTap: () {
        setState(() => _currentIndex = index);
        Navigator.pop(context);
      },
    );
  }

  Widget _buildPlaceholder(String title, {String message = 'Working on it!'}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction_rounded,
            size: 64,
            color: const Color(0xFF004AAD).withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            '$title Screen',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 8),
          Text(message, style: const TextStyle(color: Color(0xFF6B7A99))),
        ],
      ),
    );
  }
}
