import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:money_manager_app/presentation/screens/add_transation/add_transaction.dart';
import 'package:money_manager_app/presentation/screens/chart.dart';
import 'package:money_manager_app/presentation/screens/profile/profile_page.dart';
import 'package:money_manager_app/presentation/screens/records/records_page.dart';
import 'package:money_manager_app/provider/common.dart';
import 'package:money_manager_app/provider/service_providers/service_provider.dart';
import 'package:money_manager_app/utils/app_constants.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  final List<Widget> _screens = const [
    RecordsPage(),
    ChartsScreen(),
    Center(child: Text('Reports Screen')),
    ProfilePage(),
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.read(profileProviderService.notifier).getProfileData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(bottomNavIndexProvider);
    return Scaffold(
      body: SafeArea(child: _screens[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          ref.read(bottomNavIndexProvider.notifier).state = index;
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Records'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Charts'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to the new AddTransactionScreen
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const AddTransactionScreen(transactionType: TransactionType.expense,)));
        },
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
