import 'package:flutter/material.dart';
import 'package:myapp/screens/mis_report/associate_ref_report.dart';
import 'package:myapp/screens/mis_report/doctor_ref_report.dart';
import 'package:myapp/screens/mis_report/payment_receipt_report.dart';
import 'package:myapp/screens/mis_report/test_summary_report.dart';

class MISReportPage extends StatelessWidget {
  const MISReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('MIS Report'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Doctor Ref.'),
              Tab(text: 'Associate Ref.'),
              Tab(text: 'Payment Receipt'),
              Tab(text: 'Test Summary'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            DoctorRefReport(),
            AssociateRefReport(),
            PaymentReceiptReport(),
            TestSummaryReport(),
          ],
        ),
      ),
    );
  }
}
