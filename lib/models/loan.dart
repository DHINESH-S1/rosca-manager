class Loan {
  int? id;
  int accountId;
  double amount;
  double interest;
  double paidAmount;
  String startDate;
  bool isActive;

  Loan({
    this.id,
    required this.accountId,
    required this.amount,
    required this.interest,
    this.paidAmount = 0,
    required this.startDate,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'accountId': accountId,
      'amount': amount,
      'interest': interest,
      'paidAmount': paidAmount,
      'startDate': startDate,
      'isActive': isActive ? 1 : 0,
    };
  }

  factory Loan.fromMap(Map<String, dynamic> map) {
    return Loan(
      id: map['id'],
      accountId: map['accountId'],
      amount: (map['amount'] as num).toDouble(),
      interest: (map['interest'] as num).toDouble(),
      paidAmount: (map['paidAmount'] as num).toDouble(),
      startDate: map['startDate'],
      isActive: map['isActive'] == 1,
    );
  }
}
