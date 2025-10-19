class DoctorModel {
  int? id;
  String name;
  String qualification;
  String contact;
  String address;

  DoctorModel({
    this.id,
    required this.name,
    required this.qualification,
    required this.contact,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'qualification': qualification,
      'contact': contact,
      'address': address,
    };
  }

  factory DoctorModel.fromMap(Map<String, dynamic> map) {
    return DoctorModel(
      id: map['id'],
      name: map['name'],
      qualification: map['qualification'],
      contact: map['contact'],
      address: map['address'],
    );
  }
}
