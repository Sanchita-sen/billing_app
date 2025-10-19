import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';
// import '../../db/db_helper.dart';
import '../../models/entry_model.dart';

class ViewEntryPage extends StatefulWidget {
  const ViewEntryPage({super.key});

  @override
  _ViewEntryPageState createState() => _ViewEntryPageState();
}

class _ViewEntryPageState extends State<ViewEntryPage> {
  List<EntryModel> allEntries = [];
  List<EntryModel> filteredEntries = [];

  final fromDateController = TextEditingController();
  final toDateController = TextEditingController();
  final patientNameController = TextEditingController();
  String? selectedDoctor;

  List<String> doctorList = [];

  @override
  void initState() {
    super.initState();
    loadEntries();
    loadDoctors();
  }

  Future<void> loadEntries() async {
    final entries = await DBHelper().getAllEntries();
    setState(() {
      allEntries = entries;
      filteredEntries = entries;
    });
  }

  Future<void> loadDoctors() async {
    final doctors = await DBHelper().getAllDoctors();
    setState(() {
      doctorList = doctors.map((d) => d.name).toList();
    });
  }

  void applyFilters() {
    List<EntryModel> temp = allEntries;

    if (fromDateController.text.isNotEmpty) {
      final from = DateTime.parse(fromDateController.text);
      temp =
          temp
              .where(
                (e) => DateTime.parse(
                  e.date,
                ).isAfter(from.subtract(Duration(days: 1))),
              )
              .toList();
    }

    if (toDateController.text.isNotEmpty) {
      final to = DateTime.parse(toDateController.text);
      temp =
          temp
              .where(
                (e) =>
                    DateTime.parse(e.date).isBefore(to.add(Duration(days: 1))),
              )
              .toList();
    }

    if (patientNameController.text.isNotEmpty) {
      temp =
          temp
              .where(
                (e) => e.patientName.toLowerCase().contains(
                  patientNameController.text.toLowerCase(),
                ),
              )
              .toList();
    }

    if (selectedDoctor != null && selectedDoctor!.isNotEmpty) {
      temp = temp.where((e) => e.doctor == selectedDoctor).toList();
    }

    setState(() {
      filteredEntries = temp;
    });
  }

  void clearFilters() {
    fromDateController.clear();
    toDateController.clear();
    patientNameController.clear();
    selectedDoctor = null;
    setState(() {
      filteredEntries = allEntries;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View Entries')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Filters
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: fromDateController,
                    decoration: InputDecoration(
                      labelText: 'From Date (YYYY-MM-DD)',
                    ),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        fromDateController.text =
                            picked.toIso8601String().split('T').first;
                      }
                    },
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: toDateController,
                    decoration: InputDecoration(
                      labelText: 'To Date (YYYY-MM-DD)',
                    ),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        toDateController.text =
                            picked.toIso8601String().split('T').first;
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: patientNameController,
                    decoration: InputDecoration(labelText: 'Patient Name'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedDoctor,
                    hint: Text('Select Doctor'),
                    items:
                        doctorList
                            .map(
                              (doc) => DropdownMenuItem(
                                value: doc,
                                child: Text(doc),
                              ),
                            )
                            .toList(),
                    onChanged: (val) => setState(() => selectedDoctor = val),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(onPressed: applyFilters, child: Text('Search')),
                SizedBox(width: 8),
                ElevatedButton(onPressed: clearFilters, child: Text('Clear')),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    // Future print implementation
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Print feature coming soon!')),
                    );
                  },
                  child: Text('Print'),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Entries List
            Expanded(
              child: ListView.builder(
                itemCount: filteredEntries.length,
                itemBuilder: (context, index) {
                  final entry = filteredEntries[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      title: Text(
                        '${entry.patientName} (${entry.gender}, Age: ${entry.age})',
                      ),
                      subtitle: Text(
                        'Doctor: ${entry.doctor}, Date: ${entry.date}',
                      ),
                      trailing: Text('Tests: ${entry.testList.join(", ")}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
