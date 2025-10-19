class PackageModel {
  int? id;
  String name;
  double amount;
  List<String> testIds; // Now using test names

  PackageModel({
    this.id,
    required this.name,
    required this.amount,
    required this.testIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'testIds': testIds.join(','), // Store as comma-separated string
    };
  }

  // factory PackageModel.fromMap(Map<String, dynamic> map) {
  //   final rawTestIds = map['testIds'] ?? '';
  //   final testIdList =
  //       rawTestIds.isNotEmpty
  //           ? rawTestIds.split(',').map((e) => e.trim()).toList()
  //           : <String>[];

  //   return PackageModel(
  //     id: map['id'],
  //     name: map['name'],
  //     amount:
  //         map['amount'] is int
  //             ? (map['amount'] as int).toDouble()
  //             : map['amount'],
  //     testIds: testIdList,
  //   );
  // }
  factory PackageModel.fromMap(Map<String, dynamic> map) {
    final rawTestIds = map['testIds'] ?? '';
    final List<String> testIdList =
        rawTestIds.isNotEmpty
            ? List<String>.from(rawTestIds.split(',').map((e) => e.trim()))
            : <String>[];

    return PackageModel(
      id: map['id'],
      name: map['name'],
      amount:
          map['amount'] is int
              ? (map['amount'] as int).toDouble()
              : map['amount'],
      testIds: testIdList,
    );
  }
}
