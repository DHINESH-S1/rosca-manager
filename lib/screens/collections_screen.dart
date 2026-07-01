import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../services/payment_service.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key});

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {
  final paymentService = PaymentService();

  List<Payment> payments = [];

  @override
  void initState() {
    super.initState();
    loadPayments();
  }

  Future<void> loadPayments() async {
    payments = await paymentService.getAllPayments();

    setState(() {});
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Paid':
        return Colors.green;
      case 'Not Paid':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  Widget summaryCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(title),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final paidCount = payments.where((e) => e.status == 'Paid').length;

    final pendingCount = payments.where((e) => e.status == 'Pending').length;

    final notPaidCount = payments.where((e) => e.status == 'Not Paid').length;

    final totalFine = payments.fold(0.0, (sum, item) => sum + item.fine);

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Collections"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: loadPayments,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.2,
                children: [
                  summaryCard("Paid", "$paidCount", Colors.green, Icons.check),
                  summaryCard(
                    "Pending",
                    "$pendingCount",
                    Colors.orange,
                    Icons.pending,
                  ),
                  summaryCard(
                    "Not Paid",
                    "$notPaidCount",
                    Colors.red,
                    Icons.cancel,
                  ),
                  summaryCard(
                    "Fine",
                    "₹$totalFine",
                    Colors.purple,
                    Icons.currency_rupee,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Recent Collections",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 15),

              if (payments.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text("No collections yet"),
                  ),
                ),

              ...payments
                  .take(20)
                  .map(
                    (payment) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: statusColor(payment.status),
                          child: Text(
                            "${payment.weekNumber}",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text("Week ${payment.weekNumber}"),
                        subtitle: Text(payment.status),
                        trailing: Text("₹${payment.fine}"),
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
