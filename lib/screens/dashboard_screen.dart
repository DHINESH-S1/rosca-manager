import 'package:flutter/material.dart';
import 'members_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
      body: SingleChildScrollView(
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
                  dashboardCard(Icons.people, "Members", "1000", Colors.green),
                  dashboardCard(
                    Icons.currency_rupee,
                    "Collection",
                    "₹16,000",
                    Colors.blue,
                  ),
                  dashboardCard(
                    Icons.account_balance_wallet,
                    "Loans",
                    "₹2.5L",
                    Colors.orange,
                  ),
                  dashboardCard(Icons.warning, "Pending", "15", Colors.red),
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
                      );
                    },
                  ),
                  menuButton(
                    context,
                    Icons.payments,
                    "Collections",
                    Colors.blue,
                    () {},
                  ),
                  menuButton(
                    context,
                    Icons.account_balance_wallet,
                    "Loans",
                    Colors.orange,
                    () {},
                  ),
                  menuButton(
                    context,
                    Icons.bar_chart,
                    "Reports",
                    Colors.purple,
                    () {},
                  ),
                  menuButton(
                    context,
                    Icons.backup,
                    "Backup",
                    Colors.teal,
                    () {},
                  ),
                  menuButton(
                    context,
                    Icons.settings,
                    "Settings",
                    Colors.grey,
                    () {},
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
