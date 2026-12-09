import 'package:flutter/material.dart';
import '../services/entitlement_service.dart';
import '../widgets/ai_access_widgets.dart';
import 'connect_page.dart';
import 'live_data_page.dart';
import 'diagnose_page.dart';
import 'more_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    EntitlementService().outcome.addListener(_onActivationOutcome);
  }

  @override
  void dispose() {
    EntitlementService().outcome.removeListener(_onActivationOutcome);
    super.dispose();
  }

  void _onActivationOutcome() {
    final outcome = EntitlementService().outcome.value;
    if (outcome == null || !mounted) return;

    if (outcome.newlyUnlocked) {
      showAiActivatedSheet(context, outcome.endsAt);
      return;
    }

    final message = switch (outcome.status) {
      ActivationStatus.invalid =>
        'This serial was not recognised as an ATFA dongle.',
      ActivationStatus.failed when outcome.manual =>
        'Could not reach the server. Check your connection and try again.',
      ActivationStatus.expired when outcome.manual =>
        'The included AI period for this dongle has ended.',
      ActivationStatus.active when outcome.manual =>
        'This dongle is already active on your account.',
      _ => null,
    };
    if (message != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          ConnectPage(
            onNavigateToMore: () => _navigateToTab(3),
            onNavigateToTab: _navigateToTab,
          ),
          LiveDataPage(
            onNavigateToConnect: () => _navigateToTab(0),
            onNavigateToAI: () => _navigateToTab(2),
          ),
          DiagnosePage(onNavigateToConnect: () => _navigateToTab(0)),
          MorePage(onNavigateToTab: _navigateToTab),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: const Color(0xFF1E293B),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color(0xFF94A3B8),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.bluetooth_searching),
            activeIcon: Icon(Icons.bluetooth_connected),
            label: 'Connect',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Live Data',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_outlined),
            activeIcon: Icon(Icons.auto_awesome),
            label: 'Diagnose',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz_outlined),
            activeIcon: Icon(Icons.more_horiz),
            label: 'More',
          ),
        ],
      ),
    );
  }
}
