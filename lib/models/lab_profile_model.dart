class LabProfile {
  int? id;
  String labName;
  String address;
  String contactNumber;
  String regNumber;
  String contactPerson;
  String email;
  String mobile;

  LabProfile({
    this.id,
    required this.labName,
    required this.address,
    required this.contactNumber,
    required this.regNumber,
    required this.contactPerson,
    required this.email,
    required this.mobile,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'labName': labName,
      'address': address,
      'contactNumber': contactNumber,
      'regNumber': regNumber,
      'contactPerson': contactPerson,
      'email': email,
      'mobile': mobile,
    };
  }

  factory LabProfile.fromMap(Map<String, dynamic> map) {
    return LabProfile(
      id: map['id'],
      labName: map['labName'],
      address: map['address'],
      contactNumber: map['contactNumber'],
      regNumber: map['regNumber'],
      contactPerson: map['contactPerson'],
      email: map['email'],
      mobile: map['mobile'],
    );
  }
}
