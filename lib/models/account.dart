class Account {
  int? id;
  int memberId;
  int accountNumber;
  String startDate;
  String status;

  Account({
    this.id,
    required this.memberId,
    required this.accountNumber,
    required this.startDate,
    this.status = 'Active',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'memberId': memberId,
      'accountNumber': accountNumber,
      'startDate': startDate,
      'status': status,
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      id: map['id'],
      memberId: map['memberId'],
      accountNumber: map['accountNumber'],
      startDate: map['startDate'],
      status: map['status'],
    );
  }
}
