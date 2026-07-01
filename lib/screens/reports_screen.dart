import 'package:flutter/material.dart';
import '../services/payment_service.dart';
import '../services/member_service.dart';
import '../services/pdf_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final paymentService = PaymentService();
  final memberService = MemberService();
  final pdfService = PdfService();

  int totalMembers = 0;
  int paidCount = 0;
  int pendingCount = 0;
  int notPaidCount = 0;
  double totalFine = 0;

  @override
  void initState() {
    super.initState();
    loadReport();
  }

  Future<void> loadReport() async {
    final members = await memberService.getMembers();

    final payments = await paymentService.getAllPayments();

    totalMembers = members.length;

    paidCount = payments.where((e) => e.status == 'Paid').length;

    pendingCount = payments.where((e) => e.status == 'Pending').length;

    notPaidCount = payments.where((e) => e.status == 'Not Paid').length;

    totalFine = payments.fold(0.0, (sum, item) => sum + item.fine);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> exportPdf() async {
    await pdfService.generateSimpleReport(
      title: "ROSCA Report",
      lines: [
        "Total Members : $totalMembers",
        "Paid Weeks : $paidCount",
        "Pending Weeks : $pendingCount",
        "Not Paid Weeks : $notPaidCount",
        "Total Fine : ₹$totalFine",
      ],
    );
  }

  Widget reportCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35, color: color),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Reports"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: loadReport,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 1.1,
                children: [
                  reportCard(
                    "Members",
                    "$totalMembers",
                    Colors.green,
                    Icons.people,
                  ),
                  reportCard(
                    "Paid",
                    "$paidCount",
                    Colors.blue,
                    Icons.check_circle,
                  ),
                  reportCard(
                    "Pending",
                    "$pendingCount",
                    Colors.orange,
                    Icons.pending,
                  ),
                  reportCard(
                    "Not Paid",
                    "$notPaidCount",
                    Colors.red,
                    Icons.cancel,
                  ),
                  reportCard(
                    "Fine",
                    "₹$totalFine",
                    Colors.purple,
                    Icons.currency_rupee,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        "Collection Summary",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text("Total Paid Weeks : $paidCount"),
                      const SizedBox(height: 10),
                      Text("Total Pending Weeks : $pendingCount"),
                      const SizedBox(height: 10),
                      Text("Total Fine Collected : ₹$totalFine"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text("Export PDF Report"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: exportPdf,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
