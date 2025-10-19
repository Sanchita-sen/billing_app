import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class AssociateRefReport extends StatefulWidget {
  const AssociateRefReport({super.key});

  @override
  _AssociateRefReportState createState() => _AssociateRefReportState();
}

class _AssociateRefReportState extends State<AssociateRefReport> {
  DateTime? fromDate;
  DateTime? toDate;
  List<Map<String, dynamic>> reportData = [];

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    fromDate = DateTime(today.year, today.month, 1);
    toDate = today;
  }

  Future<void> _fetchReportData() async {
    // Replace with your actual DB logic
    reportData = await fetchAssociateReferralSummary(fromDate!, toDate!);
    setState(() {});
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
              onPressed: _fetchReportData,
              child: Text("Generate Report"),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Add print/export logic
              },
              child: Text("Print"),
            ),
          ],
        ),
        Divider(),
        Expanded(
          child:
              reportData.isEmpty
                  ? Center(child: Text("No data available."))
                  : SingleChildScrollView(
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text("Associate")),
                        DataColumn(label: Text("Referrals")),
                        DataColumn(label: Text("Total Amount")),
                      ],
                      rows:
                          reportData.map((item) {
                            return DataRow(
                              cells: [
                                DataCell(Text(item['associate_name'])),
                                DataCell(
                                  Text(item['referral_count'].toString()),
                                ),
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
