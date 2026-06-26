class Member {
  int? id;
  String name;
  String phone;
  String address;
  int totalAccounts;

  Member({
    this.id,
    required this.name,
    required this.phone,
    required this.address,
    this.totalAccounts = 1,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'address': address,
      'totalAccounts': totalAccounts,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      address: map['address'],
      totalAccounts: map['totalAccounts'],
    );
  }
}
