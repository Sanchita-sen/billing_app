import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class ResultEntryPage extends StatefulWidget {
  final int entryId;
  final List<String> tests;

  const ResultEntryPage({
    super.key,
    required this.entryId,
    required this.tests,
  });

  @override
  State<ResultEntryPage> createState() => _ResultEntryPageState();
}

class _ResultEntryPageState extends State<ResultEntryPage> {
  late List<TestResultField> resultFields;

  @override
  void initState() {
    super.initState();
    resultFields =
        widget.tests.map((test) => TestResultField(testName: test)).toList();
  }

  void saveResults() async {
    for (var field in resultFields) {
      await DBHelper().insertTestResult(
        widget.entryId,
        field.testName,
        field.resultController.text,
        field.unitController.text,
        field.rangeController.text,
      );
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Results saved successfully!")));
    Navigator.pop(context); // Go back to NewEntryPage
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Enter Test Results")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ...resultFields.map(
              (field) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    field.testName,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: field.resultController,
                    decoration: InputDecoration(labelText: "Result"),
                  ),
                  TextField(
                    controller: field.unitController,
                    decoration: InputDecoration(labelText: "Unit"),
                  ),
                  TextField(
                    controller: field.rangeController,
                    decoration: InputDecoration(labelText: "Reference Range"),
                  ),
                  Divider(),
                ],
              ),
            ),
            ElevatedButton(onPressed: saveResults, child: Text("Save Results")),
          ],
        ),
      ),
    );
  }
}

class TestResultField {
  final String testName;
  final TextEditingController resultController = TextEditingController();
  final TextEditingController unitController = TextEditingController();
  final TextEditingController rangeController = TextEditingController();

  TestResultField({required this.testName});
}
