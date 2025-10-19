import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/doctor_model.dart';

class ViewDoctorPage extends StatelessWidget {
  const ViewDoctorPage({super.key});

  Future<List<DoctorModel>> _fetchDoctors() async =>
      await DBHelper().getAllDoctors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("View Doctors")),
      body: FutureBuilder<List<DoctorModel>>(
        future: _fetchDoctors(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final doctors = snapshot.data!;
          if (doctors.isEmpty) return Center(child: Text("No doctors found"));

          return ListView.builder(
            itemCount: doctors.length,
            itemBuilder: (_, index) {
              final doc = doctors[index];
              return ListTile(
                leading: CircleAvatar(child: Text(doc.name[0].toUpperCase())),
                title: Text(doc.name),
                subtitle: Text("${doc.qualification} | ${doc.contact}"),
                trailing: Text(doc.address),
              );
            },
          );
        },
      ),
    );
  }
}
