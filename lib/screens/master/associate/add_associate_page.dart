import 'package:flutter/material.dart';
import '../../../models/associate_model.dart';
import '../../../core/db/db_helper.dart';

class AddAssociatePage extends StatefulWidget {
  final VoidCallback? onAssociateAdded; // ✅ Callback for notifying parent

  const AddAssociatePage({super.key, this.onAssociateAdded});

  @override
  State<AddAssociatePage> createState() => _AddAssociatePageState();
}

class _AddAssociatePageState extends State<AddAssociatePage> {
  final nameController = TextEditingController();
  final hospitalController = TextEditingController();
  final contactController = TextEditingController();
  final addressController = TextEditingController();

  void _saveAssociate() async {
    if (nameController.text.isEmpty || contactController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Name and Contact Number are required")),
      );
      return;
    }

    final associate = AssociateModel(
      name: nameController.text,
      hospital: hospitalController.text,
      contactNumber: contactController.text,
      address: addressController.text,
    );

    await DBHelper().insertAssociate(associate);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Associate added")));

    // ✅ Call the callback instead of Navigator.pop
    if (widget.onAssociateAdded != null) {
      widget.onAssociateAdded!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Associate")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: hospitalController,
              decoration: InputDecoration(labelText: "Hospital"),
            ),
            TextField(
              controller: contactController,
              decoration: InputDecoration(labelText: "Contact Number"),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              controller: addressController,
              decoration: InputDecoration(labelText: "Address"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _saveAssociate, child: Text("Save")),
          ],
        ),
      ),
    );
  }
}
