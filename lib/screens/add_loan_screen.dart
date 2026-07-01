import 'package:flutter/material.dart';
import '../models/loan.dart';
import 'package:rosca_app/services/loan_service.dart';

class AddLoanScreen extends StatefulWidget {
  final int accountId;

  const AddLoanScreen({super.key, required this.accountId});

  @override
  State<AddLoanScreen> createState() => _AddLoanScreenState();
}

class _AddLoanScreenState extends State<AddLoanScreen> {
  final amountController = TextEditingController();

  final interestController = TextEditingController();

  final loanService = LoanService();

  bool isSaving = false;

  Future<void> saveLoan() async {
    if (amountController.text.isEmpty || interestController.text.isEmpty) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final existing = await loanService.getActiveLoan(widget.accountId);

      if (existing != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("This account already has an active loan."),
            ),
          );
        }

        setState(() {
          isSaving = false;
        });

        return;
      }

      final loan = Loan(
        accountId: widget.accountId,
        amount: double.parse(amountController.text),
        interest: double.parse(interestController.text),
        startDate: DateTime.now().toString(),
      );

      await loanService.addLoan(loan);

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("$e")));
      }
    }

    setState(() {
      isSaving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Loan"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Loan Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: interestController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Weekly Interest",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isSaving ? null : saveLoan,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Save Loan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
