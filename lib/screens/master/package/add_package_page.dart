import 'package:flutter/material.dart';
import '../../../models/package_model.dart';
import '../../../models/test_model.dart';
import '../../../core/db/db_helper.dart';
class AddPackagePage extends StatefulWidget {
  final VoidCallback? onPackageAdded;

  const AddPackagePage({super.key, this.onPackageAdded});

  @override
  State<AddPackagePage> createState() => _AddPackagePageState();
}

class _AddPackagePageState extends State<AddPackagePage> {
  final nameController = TextEditingController();
  final amountController = TextEditingController();
  List<TestModel> allTests = [];
  List<String> selectedTestNames = [];

  @override
  void initState() {
    super.initState();
    _loadTests();
  }

  Future<void> _loadTests() async {
    final tests = await DBHelper().getAllTests();
    setState(() {
      allTests = tests;
    });
  }

  void _savePackage() async {
    if (nameController.text.isEmpty ||
        amountController.text.isEmpty ||
        selectedTestNames.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields and select tests")),
      );
      return;
    }

    final package = PackageModel(
      name: nameController.text,
      amount: double.tryParse(amountController.text) ?? 0,
      testIds: selectedTestNames,
    );

    await DBHelper().insertPackage(package);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Package created")));

    if (widget.onPackageAdded != null) {
      widget.onPackageAdded!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Package")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Package Name"),
            ),
            TextField(
              controller: amountController,
              decoration: InputDecoration(labelText: "Amount"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            Text("Select Tests", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView(
                children: allTests.map((test) {
                  return CheckboxListTile(
                    title: Text(test.name),
                    value: selectedTestNames.contains(test.name),
                    onChanged: (selected) {
                      setState(() {
                        selected!
                            ? selectedTestNames.add(test.name)
                            : selectedTestNames.remove(test.name);
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              onPressed: _savePackage,
              child: Text("Save Package"),
            ),
          ],
        ),
      ),
    );
  }
}

