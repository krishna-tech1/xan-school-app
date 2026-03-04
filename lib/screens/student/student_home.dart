import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../utils/constants.dart';
import '../auth/login_screen.dart';
import 'tabs/dashboard_tab.dart';
import 'tabs/attendance_tab.dart';
import 'tabs/results_tab.dart';
import 'tabs/timetable_tab.dart';
import 'tabs/homework_tab.dart';
import 'tabs/fees_tab.dart';
import 'tabs/messages_tab.dart';
import 'tabs/documents_tab.dart';
import 'tabs/announcements_tab.dart';
import 'tabs/transport_tab.dart';

class StudentHome extends StatefulWidget {
  const StudentHome({super.key});

  @override
  State<StudentHome> createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;
  String _userName = 'Parent';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _userName = prefs.getString(AppConstants.keyUserName) ?? 'Parent';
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
    return Scaffold(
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
          _getAppBarTitle(),
          style: const TextStyle(
            color: Color(0xFF1C2B4E),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF1C2B4E),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF004AAD),
            child: Text(
              _userName.isNotEmpty ? _userName[0] : 'P',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: _buildDrawer(),
      // Use a keyed widget so Flutter properly disposes and creates tabs
      body: KeyedSubtree(key: ValueKey(_currentIndex), child: _buildBody()),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0), width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex < 5 ? _currentIndex : 0,
          onTap: (index) {
            setState(() => _currentIndex = index);
          },
          // When on a drawer-only page, make selected look same as unselected
          selectedItemColor: _currentIndex < 5
              ? const Color(0xFF004AAD)
              : const Color(0xFF64748B),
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
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fact_check_rounded),
              label: 'Attendance',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.military_tech_rounded),
              label: 'Results',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_rounded),
              label: 'Time Table',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.edit_rounded),
              label: 'Homework',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return ParentDashboardTab(
          parentName: _userName,
          onTabChange: (index) => setState(() => _currentIndex = index),
        );
      case 1:
        return const AttendanceTab();
      case 2:
        return const ResultsTab();
      case 3:
        return const ParentTimetableTab();
      case 4:
        return const HomeworkTab();
      case 5:
        return const FeesTab();
      case 6:
        return const AnnouncementsTab();
      case 7:
        return const ParentMessagesTab();
      case 8:
        return const ParentDocumentsTab();
      case 9:
        return const TransportTab();
      case 10:
        return _buildPlaceholder('Settings');
      default:
        return const Center(child: Text('Page not found'));
    }
  }

  String _getAppBarTitle() {
    switch (_currentIndex) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Attendance';
      case 2:
        return 'Results';
      case 3:
        return 'Time Table';
      case 4:
        return 'Homework';
      case 5:
        return 'Fees';
      case 6:
        return 'Announcements';
      case 7:
        return 'Messages';
      case 8:
        return 'Documents';
      case 9:
        return 'Transport';
      case 10:
        return 'Settings';
      default:
        return 'Student App';
    }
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
            const SizedBox(height: 20),
            const Text(
              'XAN CONNECT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView(
                children: [
                  _drawerItem(0, Icons.grid_view_rounded, 'Dashboard'),
                  _drawerItem(1, Icons.fact_check_rounded, 'Attendance'),
                  _drawerItem(2, Icons.emoji_events_rounded, 'Results'),
                  _drawerItem(3, Icons.calendar_month_rounded, 'Time Table'),
                  _drawerItem(4, Icons.edit_rounded, 'Homework'),
                  _drawerItem(5, Icons.account_balance_wallet_rounded, 'Fees'),
                  _drawerItem(6, Icons.campaign_rounded, 'Announcements'),
                  _drawerItem(7, Icons.chat_bubble_outline_rounded, 'Messages'),
                  _drawerItem(8, Icons.description_rounded, 'Documents'),
                  _drawerItem(9, Icons.directions_bus_rounded, 'Transport'),
                  _drawerItem(10, Icons.settings_rounded, 'Settings'),
                  const Divider(color: Colors.white24, height: 32),
                  ListTile(
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: Colors.white70,
                      size: 24,
                    ),
                    title: const Text(
                      'Logout',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    onTap: _logout,
                  ),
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
        color: isSelected ? Colors.white : Colors.white70,
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white70,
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

  Widget _buildPlaceholder(String title) {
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
          const Text('Coming soon', style: TextStyle(color: Color(0xFF6B7A99))),
        ],
      ),
    );
  }
}
