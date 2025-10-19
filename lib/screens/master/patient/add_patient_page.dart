import 'package:flutter/material.dart';
import '../../../models/patient_model.dart';
import '../../../core/db/db_helper.dart';

class AddPatientPage extends StatefulWidget {
  final VoidCallback? onPatientAdded; // <-- callback for notifying parent

  const AddPatientPage({super.key, this.onPatientAdded});

  @override
  State<AddPatientPage> createState() => _AddPatientPageState();
}

class _AddPatientPageState extends State<AddPatientPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final guardianController = TextEditingController();
  final addressController = TextEditingController();
  final ageController = TextEditingController();
  final uhidController = TextEditingController();
  String selectedSex = 'Male';

  void _savePatient() async {
    if (_formKey.currentState!.validate()) {
      final patient = PatientModel(
        name: nameController.text,
        mobile: mobileController.text,
        guardian: guardianController.text,
        address: addressController.text,
        sex: selectedSex,
        age: int.parse(ageController.text),
        uhid: uhidController.text,
      );
      await DBHelper().insertPatient(patient);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Patient added')));

      // ✅ Use callback instead of Navigator.pop
      if (widget.onPatientAdded != null) {
        widget.onPatientAdded!();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Patient")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Client Name"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: mobileController,
                decoration: InputDecoration(labelText: "Mobile Number"),
              ),
              TextFormField(
                controller: guardianController,
                decoration: InputDecoration(labelText: "Father/Husband"),
              ),
              TextFormField(
                controller: addressController,
                decoration: InputDecoration(labelText: "Address"),
              ),
              DropdownButtonFormField<String>(
                value: selectedSex,
                items:
                    ['Male', 'Female', 'Other']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                onChanged: (val) => setState(() => selectedSex = val!),
                decoration: InputDecoration(labelText: "Sex"),
              ),
              TextFormField(
                controller: ageController,
                decoration: InputDecoration(labelText: "Age"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: uhidController,
                decoration: InputDecoration(labelText: "UHID"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _savePatient,
                child: Text("Save & Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
