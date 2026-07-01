import 'package:flutter/material.dart';
import '../models/loan.dart';
import '../services/loan_service.dart';
import 'loan_details_screen.dart';

class LoansScreen extends StatefulWidget {
  const LoansScreen({super.key});

  @override
  State<LoansScreen> createState() => _LoansScreenState();
}

class _LoansScreenState extends State<LoansScreen> {
  final loanService = LoanService();

  List<Loan> loans = [];

  @override
  void initState() {
    super.initState();
    loadLoans();
  }

  Future<void> loadLoans() async {
    loans = await loanService.getAllLoans();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Loans"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: loans.isEmpty
          ? const Center(child: Text("No Loans Found"))
          : ListView.builder(
              itemCount: loans.length,
              itemBuilder: (context, index) {
                final loan = loans[index];

                final balance = (loan.amount + loan.interest) - loan.paidAmount;

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: loan.isActive
                          ? Colors.green
                          : Colors.grey,
                      child: const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                      ),
                    ),
                    title: Text("₹${loan.amount}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Balance : ₹$balance"),
                        Text(loan.isActive ? "Active" : "Closed"),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LoanDetailsScreen(loan: loan),
                        ),
                      ).then((_) {
                        loadLoans();
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
