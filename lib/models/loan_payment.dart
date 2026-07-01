class LoanPayment {
  int? id;
  int loanId;
  double amount;
  String paymentDate;

  LoanPayment({
    this.id,
    required this.loanId,
    required this.amount,
    required this.paymentDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'loanId': loanId,
      'amount': amount,
      'paymentDate': paymentDate,
    };
  }

  factory LoanPayment.fromMap(Map<String, dynamic> map) {
    return LoanPayment(
      id: map['id'],
      loanId: map['loanId'],
      amount: (map['amount'] as num).toDouble(),
      paymentDate: map['paymentDate'],
    );
  }
}
