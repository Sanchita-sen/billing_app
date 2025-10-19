import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/test_model.dart';

class AddTestPage extends StatefulWidget {
  final VoidCallback? onTestAdded;

  const AddTestPage({super.key, this.onTestAdded});

  @override
  State<AddTestPage> createState() => _AddTestPageState();
}

class _AddTestPageState extends State<AddTestPage> {
  final _formKey = GlobalKey<FormState>();
  final categoryController = TextEditingController();
  final nameController = TextEditingController();
  final shortcutController = TextEditingController();
  final rateController = TextEditingController();

  List<TestDetailModel> testDetails = [];

  final testNameController = TextEditingController();
  final specimenController = TextEditingController();
  final resultController = TextEditingController();
  final unitController = TextEditingController();
  final rangeController = TextEditingController();
  final minController = TextEditingController();
  final maxController = TextEditingController();
  final codeController = TextEditingController();

  void addDetail() {
    final detail = TestDetailModel(
      testId: 0,
      testName: testNameController.text,
      specimen: specimenController.text,
      result: resultController.text,
      unit: unitController.text,
      referenceRange: rangeController.text,
      min: double.tryParse(minController.text) ?? 0,
      max: double.tryParse(maxController.text) ?? 0,
      code: codeController.text,
    );
    setState(() {
      testDetails.add(detail);
    });

    testNameController.clear();
    specimenController.clear();
    resultController.clear();
    unitController.clear();
    rangeController.clear();
    minController.clear();
    maxController.clear();
    codeController.clear();
  }

  void saveTest() async {
    final test = TestModel(
      category: categoryController.text,
      name: nameController.text,
      shortcut: shortcutController.text,
      rate: double.tryParse(rateController.text) ?? 0,
      details: testDetails,
    );
    await DBHelper().insertTest(test);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Test saved successfully')));

    // Instead of Navigator.pop(context)
    if (widget.onTestAdded != null) {
      widget.onTestAdded!(); // Go back to ViewTestPage
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Test")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                "Basic Info",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: categoryController,
                decoration: InputDecoration(labelText: "Category"),
              ),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Test Name"),
              ),
              TextFormField(
                controller: shortcutController,
                decoration: InputDecoration(labelText: "Shortcut"),
              ),
              TextFormField(
                controller: rateController,
                decoration: InputDecoration(labelText: "Rate"),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16),
              Text(
                "Test Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: testNameController,
                decoration: InputDecoration(labelText: "Test Name"),
              ),
              TextFormField(
                controller: specimenController,
                decoration: InputDecoration(labelText: "Specimen"),
              ),
              TextFormField(
                controller: resultController,
                decoration: InputDecoration(labelText: "Result"),
              ),
              TextFormField(
                controller: unitController,
                decoration: InputDecoration(labelText: "Unit"),
              ),
              TextFormField(
                controller: rangeController,
                decoration: InputDecoration(labelText: "Reference Range"),
              ),
              TextFormField(
                controller: minController,
                decoration: InputDecoration(labelText: "Min"),
              ),
              TextFormField(
                controller: maxController,
                decoration: InputDecoration(labelText: "Max"),
              ),
              TextFormField(
                controller: codeController,
                decoration: InputDecoration(labelText: "Test Code"),
              ),
              ElevatedButton(onPressed: addDetail, child: Text("Add Detail")),
              SizedBox(height: 12),
              ...testDetails.map(
                (e) =>
                    ListTile(title: Text(e.testName), subtitle: Text(e.result)),
              ),
              SizedBox(height: 16),
              ElevatedButton(onPressed: saveTest, child: Text("Save Test")),
            ],
          ),
        ),
      ),
    );
  }
}
