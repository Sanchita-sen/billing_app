class TestModel {
  int? id;
  String category;
  String name;
  String shortcut;
  double rate;
  List<TestDetailModel> details;

  TestModel({
    this.id,
    required this.category,
    required this.name,
    required this.shortcut,
    required this.rate,
    required this.details,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'name': name,
      'shortcut': shortcut,
      'rate': rate,
    };
  }
}

class TestDetailModel {
  int? id;
  int testId;
  String testName;
  String specimen;
  String result;
  String unit;
  String referenceRange;
  double min;
  double max;
  String code;

  TestDetailModel({
    this.id,
    required this.testId,
    required this.testName,
    required this.specimen,
    required this.result,
    required this.unit,
    required this.referenceRange,
    required this.min,
    required this.max,
    required this.code,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'testId': testId,
      'testName': testName,
      'specimen': specimen,
      'result': result,
      'unit': unit,
      'referenceRange': referenceRange,
      'min': min,
      'max': max,
      'code': code,
    };
  }
}
