import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class TestSummaryReport extends StatefulWidget {
  const TestSummaryReport({super.key});

  @override
  _TestSummaryReportState createState() => _TestSummaryReportState();
}

class _TestSummaryReportState extends State<TestSummaryReport> {
  DateTime? fromDate;
  DateTime? toDate;
  List<Map<String, dynamic>> testSummary = [];

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    fromDate = DateTime(today.year, today.month, 1);
    toDate = today;
  }

  Future<void> _selectDate(BuildContext context, bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? fromDate! : toDate!,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromDate = picked;
        } else {
          toDate = picked;
        }
      });
    }
  }

  Future<void> _fetchTestSummary() async {
    testSummary = await fetchTestSummaryReport(fromDate!, toDate!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            TextButton(
              onPressed: () => _selectDate(context, true),
              child: Text(
                "From: ${fromDate?.toLocal().toString().split(' ')[0]}",
              ),
            ),
            TextButton(
              onPressed: () => _selectDate(context, false),
              child: Text("To: ${toDate?.toLocal().toString().split(' ')[0]}"),
            ),
            ElevatedButton(
              onPressed: _fetchTestSummary,
              child: Text("Generate Report"),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Add print/export functionality
              },
              child: Text("Print"),
            ),
          ],
        ),
        Divider(),
        Expanded(
          child:
              testSummary.isEmpty
                  ? Center(child: Text("No test summary found."))
                  : SingleChildScrollView(
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text("Test Name")),
                        DataColumn(label: Text("Count")),
                        DataColumn(label: Text("Rate")),
                        DataColumn(label: Text("Total")),
                      ],
                      rows:
                          testSummary.map((item) {
                            return DataRow(
                              cells: [
                                DataCell(Text(item['test_name'])),
                                DataCell(Text(item['count'].toString())),
                                DataCell(Text("₹${item['rate']}")),
                                DataCell(Text("₹${item['total_amount']}")),
                              ],
                            );
                          }).toList(),
                    ),
                  ),
        ),
      ],
    );
  }
}
