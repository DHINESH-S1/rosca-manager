class Payment {
  int? id;
  int accountId;
  int weekNumber;
  String status;
  double fine;
  String? paidDate;
  String remarks;

  Payment({
    this.id,
    required this.accountId,
    required this.weekNumber,
    this.status = 'Pending',
    this.fine = 0,
    this.paidDate,
    this.remarks = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'accountId': accountId,
      'weekNumber': weekNumber,
      'status': status,
      'fine': fine,
      'paidDate': paidDate,
      'remarks': remarks,
    };
  }

  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      id: map['id'],
      accountId: map['accountId'],
      weekNumber: map['weekNumber'],
      status: map['status'],
      fine: (map['fine'] ?? 0).toDouble(),
      paidDate: map['paidDate'],
      remarks: map['remarks'] ?? '',
    );
  }
}
