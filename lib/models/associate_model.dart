class AssociateModel {
  int? id;
  String name;
  String hospital;
  String contactNumber;
  String address;

  AssociateModel({
    this.id,
    required this.name,
    required this.hospital,
    required this.contactNumber,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'hospital': hospital,
      'contactNumber': contactNumber,
      'address': address,
    };
  }

  factory AssociateModel.fromMap(Map<String, dynamic> map) {
    return AssociateModel(
      id: map['id'],
      name: map['name'],
      hospital: map['hospital'],
      contactNumber: map['contactNumber'],
      address: map['address'],
    );
  }
}
