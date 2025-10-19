import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/associate_model.dart';

class ViewAssociatePage extends StatelessWidget {
  const ViewAssociatePage({super.key});

  Future<List<AssociateModel>> _fetchAssociates() async =>
      await DBHelper().getAllAssociates();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("View Associates")),
      body: FutureBuilder<List<AssociateModel>>(
        future: _fetchAssociates(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final associates = snapshot.data!;
          if (associates.isEmpty) {
            return Center(child: Text("No associates found"));
          }

          return ListView.builder(
            itemCount: associates.length,
            itemBuilder: (_, index) {
              final a = associates[index];
              return ListTile(
                title: Text(a.name),
                subtitle: Text(
                  "${a.hospital} | ${a.contactNumber}\n${a.address}",
                ),
              );
            },
          );
        },
      ),
    );
  }
}
