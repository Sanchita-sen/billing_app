import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:myapp/core/db/db_helper.dart';
import 'package:myapp/screens/new_entry/result_entry_page.dart';
import '../../models/entry_model.dart';

class NewEntryPage extends StatefulWidget {
  const NewEntryPage({super.key});

  @override
  _NewEntryPageState createState() => _NewEntryPageState();
}

class _NewEntryPageState extends State<NewEntryPage> {
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final uhidController = TextEditingController();
  final ageController = TextEditingController();

  String selectedGender = 'Male';
  String? selectedDoctor;
  String? selectedAssociate;
  String? selectedPackage;

  List<String> selectedTests = [];

  List<String> testList = [];
  List<String> packageList = [];
  List<String> doctorList = [];
  List<String> associateList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final db = DBHelper();
    final tests = await db.getAllTests();
    final packages = await db.getAllPackages();
    final doctors = await db.getAllDoctors();
    final associates = await db.getAllAssociates();

    setState(() {
      testList =
          tests.map((t) => t.name).where((name) => name.isNotEmpty).toList();
      packageList = packages.map((p) => p.name).cast<String>().toList();
      doctorList = doctors.map((d) => d.name).toList();
      associateList = associates.map((a) => a.name).toList();
    });
  }

  void saveEntry() async {
    if (nameController.text.isEmpty || selectedTests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please enter patient name and select at least one test.",
          ),
        ),
      );
      return;
    }

    final entry = EntryModel(
      patientName: nameController.text,
      gender: selectedGender,
      age: int.tryParse(ageController.text) ?? 0,
      mobile: mobileController.text,
      address: addressController.text,
      uhid: uhidController.text,
      doctor: selectedDoctor ?? '',
      associate: selectedAssociate ?? '',
      date: DateTime.now().toString().split(" ").first,
      testList: selectedTests,
      package: selectedPackage,
    );

    // await DBHelper().insertEntry(entry);
    // ScaffoldMessenger.of(
    //   context,
    // ).showSnackBar(SnackBar(content: Text("Entry saved successfully!")));
    // clearForm();
    int entryId = await DBHelper().insertEntry(entry);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Entry saved. Please enter test results.")),
    );

    // Navigate to test result entry page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) =>
                ResultEntryPage(entryId: entryId, tests: selectedTests),
      ),
    );

    // Optional: clear form after returning
    clearForm();
  }

  void clearForm() {
    nameController.clear();
    mobileController.clear();
    addressController.clear();
    uhidController.clear();
    ageController.clear();
    setState(() {
      selectedGender = 'Male';
      selectedDoctor = null;
      selectedAssociate = null;
      selectedPackage = null;
      selectedTests.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New Entry")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Patient Name"),
            ),
            TextField(
              controller: mobileController,
              decoration: InputDecoration(labelText: "Mobile"),
            ),
            TextField(
              controller: addressController,
              decoration: InputDecoration(labelText: "Address"),
            ),
            TextField(
              controller: uhidController,
              decoration: InputDecoration(labelText: "UHID"),
            ),
            TextField(
              controller: ageController,
              decoration: InputDecoration(labelText: "Age"),
            ),
            DropdownButtonFormField(
              value: selectedGender,
              decoration: InputDecoration(labelText: "Gender"),
              items:
                  ['Male', 'Female', 'Other']
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
              onChanged: (value) => setState(() => selectedGender = value!),
            ),
            DropdownButtonFormField(
              value: selectedDoctor,
              decoration: InputDecoration(labelText: "Ref By (Doctor)"),
              items:
                  doctorList
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
              onChanged: (value) => setState(() => selectedDoctor = value),
            ),
            DropdownButtonFormField(
              value: selectedAssociate,
              decoration: InputDecoration(labelText: "Associate"),
              items:
                  associateList
                      .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                      .toList(),
              onChanged: (value) => setState(() => selectedAssociate = value),
            ),
            DropdownButtonFormField(
              value: selectedPackage,
              decoration: InputDecoration(
                labelText: "Select Package (Optional)",
              ),
              items:
                  packageList
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
              onChanged: (value) => setState(() => selectedPackage = value),
            ),
            SizedBox(height: 20),
            MultiSelectDialogField(
              items:
                  testList
                      .map((test) => MultiSelectItem<String>(test, test))
                      .toList(),
              title: Text("Tests"),
              selectedColor: Colors.blue,
              buttonText: Text("Select Tests"),
              buttonIcon: Icon(Icons.arrow_drop_down),
              initialValue: selectedTests,
              onConfirm: (values) {
                setState(() {
                  selectedTests = List<String>.from(values);
                });
              },
              chipDisplay: MultiSelectChipDisplay(
                onTap: (value) {
                  setState(() {
                    selectedTests.remove(value);
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: saveEntry, child: Text("Save Entry")),
          ],
        ),
      ),
    );
  }
}
