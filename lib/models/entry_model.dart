class EntryModel {
  int? id;
  String patientName;
  String gender;
  int age;
  String mobile;
  String address;
  String uhid;
  String doctor;
  String associate;
  String date;
  List<String> testList;
  String? package;

  EntryModel({
    this.id,
    required this.patientName,
    required this.gender,
    required this.age,
    required this.mobile,
    required this.address,
    required this.uhid,
    required this.doctor,
    required this.associate,
    required this.date,
    required this.testList,
    this.package,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientName': patientName,
      'gender': gender,
      'age': age,
      'mobile': mobile,
      'address': address,
      'uhid': uhid,
      'doctor': doctor,
      'associate': associate,
      'date': date,
      'testList': testList.join(','), // Store as comma-separated
      'package': package,
    };
  }

  factory EntryModel.fromMap(Map<String, dynamic> map) {
    return EntryModel(
      id: map['id'],
      patientName: map['patientName'],
      gender: map['gender'],
      age: map['age'],
      mobile: map['mobile'],
      address: map['address'],
      uhid: map['uhid'],
      doctor: map['doctor'],
      associate: map['associate'],
      date: map['date'],
      testList: map['testList'].toString().split(','),
      package: map['package'],
    );
  }
}
