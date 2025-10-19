import 'package:flutter/material.dart';
import '../../../core/db/db_helper.dart';
import '../../../models/test_model.dart';

class ViewTestPage extends StatelessWidget {
  const ViewTestPage({super.key});

  Future<List<TestModel>> _fetchTests() async => await DBHelper().getAllTests();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("All Tests")),
      body: FutureBuilder<List<TestModel>>(
        future: _fetchTests(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final tests = snapshot.data!;
          return ListView.builder(
            itemCount: tests.length,
            itemBuilder: (_, index) {
              final test = tests[index];
              return ExpansionTile(
                title: Text(test.name),
                subtitle: Text("Rate: ₹${test.rate}"),
                children:
                    test.details
                        .map(
                          (d) => ListTile(
                            title: Text(d.testName),
                            subtitle: Text(
                              "Result: ${d.result}, Unit: ${d.unit}",
                            ),
                          ),
                        )
                        .toList(),
              );
            },
          );
        },
      ),
    );
  }
}
