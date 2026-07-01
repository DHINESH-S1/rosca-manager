import 'package:flutter/material.dart';
import '../models/loan.dart';
import '../models/loan_payment.dart';
import '../services/loan_service.dart';
import '../services/loan_payment_service.dart';

class LoanDetailsScreen extends StatefulWidget {
  final Loan loan;

  const LoanDetailsScreen({super.key, required this.loan});

  @override
  State<LoanDetailsScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends State<LoanDetailsScreen> {
  final loanService = LoanService();
  final loanPaymentService = LoanPaymentService();

  final paymentController = TextEditingController();

  late Loan loan;

  List<LoanPayment> history = [];

  @override
  void initState() {
    super.initState();
    loan = widget.loan;
    loadHistory();
  }

  Future<void> loadHistory() async {
    history = await loanPaymentService.getPayments(loan.id!);

    if (mounted) {
      setState(() {});
    }
  }

  double get balance {
    return (loan.amount + loan.interest) - loan.paidAmount;
  }

  Future<void> makePayment() async {
    if (paymentController.text.isEmpty) {
      return;
    }

    final amount = double.parse(paymentController.text);

    loan.paidAmount += amount;

    await loanPaymentService.addPayment(
      LoanPayment(
        loanId: loan.id!,
        amount: amount,
        paymentDate: DateTime.now().toString(),
      ),
    );

    if (balance <= 0) {
      loan.isActive = false;
    }

    await loanService.updateLoan(loan);

    if (!loan.isActive) {
      await loanService.closeLoan(loan.id!);
    }

    paymentController.clear();

    await loadHistory();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Loan Details"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Loan Amount : ₹${loan.amount}"),
                    const SizedBox(height: 10),
                    Text("Interest : ₹${loan.interest}"),
                    const SizedBox(height: 10),
                    Text("Paid : ₹${loan.paidAmount}"),
                    const SizedBox(height: 10),
                    Text("Balance : ₹$balance"),
                    const SizedBox(height: 10),
                    Text(loan.isActive ? "Status : Active" : "Status : Closed"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (loan.isActive)
              TextField(
                controller: paymentController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Repayment Amount",
                  border: OutlineInputBorder(),
                ),
              ),

            const SizedBox(height: 20),

            if (loan.isActive)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: makePayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text("Save Payment"),
                ),
              ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Payment History",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: history.isEmpty
                  ? const Center(child: Text("No Payments Yet"))
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final item = history[index];

                        return Card(
                          child: ListTile(
                            leading: const Icon(
                              Icons.payments,
                              color: Colors.green,
                            ),
                            title: Text("₹${item.amount}"),
                            subtitle: Text(item.paymentDate),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
