import 'package:flutter/material.dart';
import 'members_screen.dart';
import 'collections_screen.dart';
import 'reports_screen.dart';
import 'loans_screen.dart';
import 'settings_screen.dart';

import '../services/member_service.dart';
import '../services/account_service.dart';
import '../services/payment_service.dart';
import '../services/loan_service.dart';
import '../services/backup_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final memberService = MemberService();
  final accountService = AccountService();
  final paymentService = PaymentService();
  final loanService = LoanService();

  int totalMembers = 0;
  int totalAccounts = 0;
  int paidWeeks = 0;
  int pendingWeeks = 0;
  double totalFine = 0;
  int activeLoans = 0;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    final members = await memberService.getMembers();

    final accounts = await accountService.getAllAccounts();

    final payments = await paymentService.getAllPayments();

    final loans = await loanService.getAllLoans();

    totalMembers = members.length;
    totalAccounts = accounts.length;

    paidWeeks = payments.where((e) => e.status == 'Paid').length;

    pendingWeeks = payments.where((e) => e.status != 'Paid').length;

    totalFine = payments.fold(0.0, (sum, e) => sum + e.fine);

    activeLoans = loans.where((e) => e.isActive).length;

    if (mounted) {
      setState(() {});
    }
  }

  Widget dashboardCard(IconData icon, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget menuButton(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("ROSCA Manager"),
      ),
      body: RefreshIndicator(
        onRefresh: loadDashboard,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome, Admin 👋",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 25),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: 1,
                  children: [
                    dashboardCard(
                      Icons.people,
                      "Members",
                      "$totalMembers",
                      Colors.green,
                    ),
                    dashboardCard(
                      Icons.account_balance,
                      "Accounts",
                      "$totalAccounts",
                      Colors.blue,
                    ),
                    dashboardCard(
                      Icons.account_balance_wallet,
                      "Active Loans",
                      "$activeLoans",
                      Colors.orange,
                    ),
                    dashboardCard(
                      Icons.warning,
                      "Pending Weeks",
                      "$pendingWeeks",
                      Colors.red,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1,
                  children: [
                    menuButton(
                      context,
                      Icons.people,
                      "Members",
                      Colors.green,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MembersScreen(),
                          ),
                        ).then((_) {
                          loadDashboard();
                        });
                      },
                    ),
                    menuButton(
                      context,
                      Icons.payments,
                      "Collections",
                      Colors.blue,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CollectionsScreen(),
                          ),
                        );
                      },
                    ),
                    menuButton(
                      context,
                      Icons.account_balance_wallet,
                      "Loans",
                      Colors.orange,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoansScreen(),
                          ),
                        ).then((_) {
                          loadDashboard();
                        });
                      },
                    ),
                    menuButton(
                      context,
                      Icons.bar_chart,
                      "Reports",
                      Colors.purple,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ReportsScreen(),
                          ),
                        );
                      },
                    ),
                    menuButton(
                      context,
                      Icons.backup,
                      "Backup",
                      Colors.teal,
                      () async {
                        final backupService = BackupService();

                        await backupService.backupDatabase();

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Backup created')),
                          );
                        }
                      },
                    ),

                    menuButton(
                      context,
                      Icons.restore,
                      "Restore",
                      Colors.indigo,
                      () async {
                        final backupService = BackupService();

                        final restored = await backupService.restoreDatabase();

                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              restored
                                  ? 'Database restored. Restart app.'
                                  : 'Restore cancelled',
                            ),
                          ),
                        );
                      },
                    ),
                    menuButton(
                      context,
                      Icons.settings,
                      "Settings",
                      Colors.grey,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
