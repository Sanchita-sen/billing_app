import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';
import 'package:myapp/models/lab_profile_model.dart';
// Adjust this path as per your project
// Model for LabProfile

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  _UpdateProfilePageState createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final _labNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactController = TextEditingController();
  final _regNumberController = TextEditingController();
  final _personController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await DBHelper().getLabProfile();
    if (profile != null) {
      _labNameController.text = profile.labName;
      _addressController.text = profile.address;
      _contactController.text = profile.contactNumber;
      _regNumberController.text = profile.regNumber;
      _personController.text = profile.contactPerson;
      _emailController.text = profile.email;
      _mobileController.text = profile.mobile;
    }
  }

  void _saveProfile() async {
    final profile = LabProfile(
      labName: _labNameController.text,
      address: _addressController.text,
      contactNumber: _contactController.text,
      regNumber: _regNumberController.text,
      contactPerson: _personController.text,
      email: _emailController.text,
      mobile: _mobileController.text,
    );
    await DBHelper().insertOrUpdateLabProfile(profile);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Profile updated')));
  }

  void _confirmSave() async {
    if (_formKey.currentState!.validate()) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder:
            (context) => AlertDialog(
              title: Text("Confirm Update"),
              content: Text("Do you want to save the changes?"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text("Save"),
                ),
              ],
            ),
      );

      if (confirmed == true) {
        _saveProfile();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _labNameController,
                decoration: InputDecoration(labelText: "Lab Name"),
                validator: (val) => val!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(labelText: "Address"),
                validator: (val) => val!.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: _contactController,
                decoration: InputDecoration(labelText: "Contact Number"),
              ),
              TextFormField(
                controller: _regNumberController,
                decoration: InputDecoration(
                  labelText: "Lab Registration Number",
                ),
              ),
              TextFormField(
                controller: _personController,
                decoration: InputDecoration(labelText: "Contact Person"),
              ),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: "Email ID"),
                validator: (val) {
                  if (val == null || val.isEmpty) return null;
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  return emailRegex.hasMatch(val) ? null : "Enter valid email";
                },
              ),
              TextFormField(
                controller: _mobileController,
                decoration: InputDecoration(labelText: "Mobile Number"),
                keyboardType: TextInputType.phone,
                validator: (val) {
                  if (val == null || val.isEmpty) return null;
                  return val.length >= 10 ? null : "Enter valid mobile number";
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _confirmSave,
                child: Text("Update & Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
