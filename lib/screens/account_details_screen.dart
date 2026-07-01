import 'package:flutter/material.dart';
import '../models/account.dart';
import '../models/payment.dart';
import '../services/payment_service.dart';
import 'add_loan_screen.dart';
import '../services/loan_service.dart';
import '../models/loan.dart';
import 'loan_details_screen.dart';

class AccountDetailsScreen extends StatefulWidget {
  final Account account;

  const AccountDetailsScreen({super.key, required this.account});

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  final paymentService = PaymentService();
  final loanService = LoanService();

  Loan? activeLoan;

  List<Payment> payments = [];

  @override
  void initState() {
    super.initState();
    loadPayments();
    loadLoan();
  }

  Future<void> loadPayments() async {
    payments = await paymentService.getPayments(widget.account.id!);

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

  Future<void> loadLoan() async {
    activeLoan = await loanService.getActiveLoan(widget.account.id!);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> updateStatus(Payment payment) async {
    String selectedStatus = payment.status;

    final fineController = TextEditingController(text: payment.fine.toString());

    final remarksController = TextEditingController(text: payment.remarks);

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text("Week ${payment.weekNumber}"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedStatus,
                      decoration: const InputDecoration(labelText: "Status"),
                      items: const [
                        DropdownMenuItem(value: "Paid", child: Text("Paid")),
                        DropdownMenuItem(
                          value: "Not Paid",
                          child: Text("Not Paid"),
                        ),
                        DropdownMenuItem(
                          value: "Pending",
                          child: Text("Pending"),
                        ),
                      ],
                      onChanged: (value) {
                        setDialogState(() {
                          selectedStatus = value!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: fineController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Fine",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      controller: remarksController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: "Remarks",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    payment.status = selectedStatus;

                    payment.fine = double.tryParse(fineController.text) ?? 0;

                    payment.remarks = remarksController.text;

                    payment.paidDate = selectedStatus == "Paid"
                        ? DateTime.now().toString()
                        : null;

                    await paymentService.updatePayment(payment);

                    if (mounted) {
                      Navigator.pop(context);
                    }

                    loadPayments();
                  },
                  child: const Text("Save"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final paidCount = payments.where((e) => e.status == 'Paid').length;

    final pendingCount = payments.where((e) => e.status != 'Paid').length;

    final totalFine = payments.fold(0.0, (sum, item) => sum + item.fine);

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: Text("Account ${widget.account.accountNumber}"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Account Summary",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text("Paid Weeks : $paidCount"),
                    const SizedBox(height: 10),
                    Text("Pending Weeks : $pendingCount"),
                    const SizedBox(height: 10),
                    Text("Total Fine : ₹$totalFine"),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.account_balance_wallet),
                label: Text(activeLoan == null ? "Add Loan" : "View Loan"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: () async {
                  if (activeLoan == null) {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AddLoanScreen(accountId: widget.account.id!),
                      ),
                    );

                    if (result == true) {
                      await loadLoan();
                    }
                  } else {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoanDetailsScreen(loan: activeLoan!),
                      ),
                    );

                    await loadLoan();
                  }
                },
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: ListView.builder(
              itemCount: payments.length,
              itemBuilder: (context, index) {
                final payment = payments[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 6,
                  ),
                  child: ListTile(
                    onTap: () {
                      updateStatus(payment);
                    },
                    leading: CircleAvatar(
                      backgroundColor: statusColor(payment.status),
                      child: Text(
                        "${payment.weekNumber}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text("Week ${payment.weekNumber}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(payment.status),
                        Text("Fine: ₹${payment.fine}"),
                      ],
                    ),
                    trailing: const Icon(Icons.edit),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
