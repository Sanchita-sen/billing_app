import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/package_model.dart';

class ViewPackagePage extends StatelessWidget {
  const ViewPackagePage({super.key});

  Future<List<PackageModel>> _fetchPackages() async {
    try {
      final packages = await DBHelper().getAllPackages();
      return packages;
    } catch (e) {
      print("Error loading packages: $e");
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("View Packages")),
      body: FutureBuilder<List<PackageModel>>(
        future: _fetchPackages(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError ||
              !snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return Center(child: Text("No packages found."));
          }

          final packages = snapshot.data!;

          return ListView.builder(
            itemCount: packages.length,
            itemBuilder: (context, index) {
              final pkg = packages[index];
              return Card(
                margin: EdgeInsets.all(8),
                child: ListTile(
                  title: Text(pkg.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Amount: ₹${pkg.amount.toStringAsFixed(2)}"),
                      Text("Tests: ${pkg.testIds.join(', ')}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
