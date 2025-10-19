import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/patient_model.dart';

class ViewPatientPage extends StatelessWidget {
  const ViewPatientPage({super.key});

  Future<List<PatientModel>> _fetchPatients() async =>
      await DBHelper().getAllPatients();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("View Patients")),
      body: FutureBuilder<List<PatientModel>>(
        future: _fetchPatients(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final patients = snapshot.data!;
          if (patients.isEmpty) return Center(child: Text("No patients found"));

          return ListView.builder(
            itemCount: patients.length,
            itemBuilder: (_, index) {
              final p = patients[index];
              return ListTile(
                title: Text("${p.name} (${p.sex}, ${p.age}y)"),
                subtitle: Text("UHID: ${p.uhid} | ${p.mobile}"),
                trailing: Text(p.address),
              );
            },
          );
        },
      ),
    );
  }
}
