// import 'package:flutter/material.dart';
// import '../../../core/db/db_helper.dart';
// import '../../../models/doctor_model.dart';

// class AddDoctorPage extends StatefulWidget {
//   const AddDoctorPage({super.key, required void Function() onDoctorAdded});

//   @override
//   State<AddDoctorPage> createState() => _AddDoctorPageState();
// }

// class _AddDoctorPageState extends State<AddDoctorPage> {
//   final _formKey = GlobalKey<FormState>();
//   final nameController = TextEditingController();
//   final qualificationController = TextEditingController();
//   final contactController = TextEditingController();
//   final addressController = TextEditingController();

//   void _saveDoctor() async {
//     if (_formKey.currentState!.validate()) {
//       final doctor = DoctorModel(
//         name: nameController.text,
//         qualification: qualificationController.text,
//         contact: contactController.text,
//         address: addressController.text,
//       );
//       await DBHelper().insertDoctor(doctor);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Doctor added successfully')));
//       // Navigator.pop(context);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Add Doctor")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: nameController,
//                 decoration: InputDecoration(labelText: "Name"),
//                 validator: (val) => val!.isEmpty ? 'Required' : null,
//               ),
//               TextFormField(
//                 controller: qualificationController,
//                 decoration: InputDecoration(labelText: "Qualification"),
//               ),
//               TextFormField(
//                 controller: contactController,
//                 decoration: InputDecoration(labelText: "Contact"),
//               ),
//               TextFormField(
//                 controller: addressController,
//                 decoration: InputDecoration(labelText: "Address"),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _saveDoctor,
//                 child: Text("Save Doctor"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/doctor_model.dart';

class AddDoctorPage extends StatefulWidget {
  final VoidCallback? onDoctorAdded;

  const AddDoctorPage({super.key, this.onDoctorAdded});

  @override
  State<AddDoctorPage> createState() => _AddDoctorPageState();
}

class _AddDoctorPageState extends State<AddDoctorPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final qualificationController = TextEditingController();
  final contactController = TextEditingController();
  final addressController = TextEditingController();

  void _saveDoctor() async {
    if (_formKey.currentState!.validate()) {
      final doctor = DoctorModel(
        name: nameController.text,
        qualification: qualificationController.text,
        contact: contactController.text,
        address: addressController.text,
      );
      await DBHelper().insertDoctor(doctor);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Doctor added successfully')));

      // Call the callback to return to ViewDoctorPage
      if (widget.onDoctorAdded != null) {
        widget.onDoctorAdded!();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Doctor")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Name"),
                validator: (val) => val!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: qualificationController,
                decoration: InputDecoration(labelText: "Qualification"),
              ),
              TextFormField(
                controller: contactController,
                decoration: InputDecoration(labelText: "Contact"),
              ),
              TextFormField(
                controller: addressController,
                decoration: InputDecoration(labelText: "Address"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveDoctor,
                child: Text("Save Doctor"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
