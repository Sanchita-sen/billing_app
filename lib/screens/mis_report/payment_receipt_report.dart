import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class PaymentReceiptReport extends StatefulWidget {
  const PaymentReceiptReport({super.key});

  @override
  _PaymentReceiptReportState createState() => _PaymentReceiptReportState();
}

class _PaymentReceiptReportState extends State<PaymentReceiptReport> {
  DateTime? fromDate;
  DateTime? toDate;
  List<Map<String, dynamic>> receipts = [];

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

  Future<void> _fetchReceipts() async {
    receipts = await fetchPaymentReceipts(fromDate!, toDate!);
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
              onPressed: _fetchReceipts,
              child: Text("Generate Report"),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Add export or print logic
              },
              child: Text("Print"),
            ),
          ],
        ),
        Divider(),
        Expanded(
          child:
              receipts.isEmpty
                  ? Center(child: Text("No receipts found."))
                  : SingleChildScrollView(
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text("Date")),
                        DataColumn(label: Text("Patient Name")),
                        DataColumn(label: Text("UHID")),
                        DataColumn(label: Text("Amount")),
                      ],
                      rows:
                          receipts.map((item) {
                            return DataRow(
                              cells: [
                                DataCell(
                                  Text(item['date'].toString().split(' ')[0]),
                                ),
                                DataCell(Text(item['patient_name'])),
                                DataCell(Text(item['uhid'] ?? '-')),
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
