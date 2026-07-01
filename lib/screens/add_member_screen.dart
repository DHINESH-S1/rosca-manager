import 'package:flutter/material.dart';
import '../models/member.dart';
import '../models/account.dart';
import '../services/member_service.dart';
import '../services/account_service.dart';
import '../services/payment_service.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({super.key});

  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  final memberService = MemberService();
  final accountService = AccountService();
  final paymentService = PaymentService();

  int selectedAccounts = 1;
  bool isSaving = false;

  Future<void> saveMember() async {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please enter member name")));
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final member = Member(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        totalAccounts: selectedAccounts,
      );

      final memberId = await memberService.addMember(member);

      print("Member ID: $memberId");

      for (int i = 1; i <= selectedAccounts; i++) {
        print("Creating Account $i");

        final accountId = await accountService.addAccount(
          Account(
            memberId: memberId,
            accountNumber: i,
            startDate: DateTime.now().toIso8601String(),
          ),
        );

        print("Account $i created. ID = $accountId");

        await paymentService.create54Weeks(accountId);

        print("54 weeks created for Account $i");
      }

      print("All accounts and payments created");

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      print("ERROR: $e");

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Member"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Member Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<int>(
              value: selectedAccounts,
              decoration: const InputDecoration(
                labelText: "Number of Accounts",
                border: OutlineInputBorder(),
              ),
              items: [1, 2, 3, 4, 5]
                  .map((e) => DropdownMenuItem(value: e, child: Text("$e")))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedAccounts = value!;
                });
              },
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isSaving ? null : saveMember,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Save Member", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
