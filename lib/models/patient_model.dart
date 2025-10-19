class PatientModel {
  int? id;
  String name;
  String mobile;
  String guardian;
  String address;
  String sex;
  int age;
  String uhid;

  PatientModel({
    this.id,
    required this.name,
    required this.mobile,
    required this.guardian,
    required this.address,
    required this.sex,
    required this.age,
    required this.uhid,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'guardian': guardian,
      'address': address,
      'sex': sex,
      'age': age,
      'uhid': uhid,
    };
  }

  factory PatientModel.fromMap(Map<String, dynamic> map) {
    return PatientModel(
      id: map['id'],
      name: map['name'],
      mobile: map['mobile'],
      guardian: map['guardian'],
      address: map['address'],
      sex: map['sex'],
      age: map['age'],
      uhid: map['uhid'],
    );
  }
}
