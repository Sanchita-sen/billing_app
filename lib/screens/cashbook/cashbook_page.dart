import 'package:flutter/material.dart';
import 'package:myapp/core/db/db_helper.dart';

class CashbookPage extends StatefulWidget {
  const CashbookPage({super.key});

  @override
  _CashbookPageState createState() => _CashbookPageState();
}

class _CashbookPageState extends State<CashbookPage> {
  final _formKey = GlobalKey<FormState>();

  DateTime entryDate = DateTime.now();
  String particular = '';
  String description = '';
  double amount = 0.0;
  String transactionType = 'CR'; // CR or DR

  List<Map<String, dynamic>> cashbookEntries = [];
  double openingBalance = 0.0;

  DateTime? searchFromDate;
  DateTime? searchToDate;
  String searchParticular = '';

  @override
  void initState() {
    super.initState();
    searchFromDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
    searchToDate = DateTime.now();
    _loadOpeningBalance();
    _fetchEntries();
  }

  Future<void> _loadOpeningBalance() async {
    openingBalance = await getOpeningBalance();
    setState(() {});
  }

  Future<void> _fetchEntries() async {
    cashbookEntries = await fetchCashbookEntries(
      searchFromDate!,
      searchToDate!,
      searchParticular,
    );
    setState(() {});
  }

  Future<void> _selectDate(BuildContext context, bool isEntryDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate:
          isEntryDate ? entryDate : (isEntryDate ? entryDate : DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isEntryDate) {
          entryDate = picked;
        }
      });
    }
  }

  Future<void> _selectSearchDate(BuildContext context, bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? searchFromDate! : searchToDate!,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          searchFromDate = picked;
        } else {
          searchToDate = picked;
        }
      });
      _fetchEntries();
    }
  }

  void _saveEntry() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      await insertCashbookEntry({
        'entry_date': entryDate.toIso8601String(),
        'particular': particular,
        'description': description,
        'amount': amount,
        'transaction_type': transactionType,
      });

      _formKey.currentState!.reset();
      setState(() {
        entryDate = DateTime.now();
        transactionType = 'CR';
      });

      _fetchEntries();
      _loadOpeningBalance();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Add Entry Form
        Form(
          key: _formKey,
          child: Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Entry Date: "),
                      TextButton(
                        onPressed: () => _selectDate(context, true),
                        child: Text(
                          entryDate.toLocal().toString().split(' ')[0],
                        ),
                      ),
                      Spacer(),
                      DropdownButton<String>(
                        value: transactionType,
                        items:
                            ['CR', 'DR']
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                        onChanged: (val) {
                          setState(() {
                            transactionType = val!;
                          });
                        },
                      ),
                    ],
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Particular"),
                    validator:
                        (val) =>
                            val == null || val.isEmpty
                                ? "Enter particular"
                                : null,
                    onSaved: (val) => particular = val!,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Description"),
                    onSaved: (val) => description = val ?? '',
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Amount"),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (val) {
                      if (val == null || val.isEmpty) return "Enter amount";
                      if (double.tryParse(val) == null) {
                        return "Enter valid amount";
                      }
                      return null;
                    },
                    onSaved: (val) => amount = double.parse(val!),
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _saveEntry,
                    child: Text("Save Entry"),
                  ),
                ],
              ),
            ),
          ),
        ),

        Divider(),

        // Search Section
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              TextButton(
                onPressed: () => _selectSearchDate(context, true),
                child: Text(
                  "From: ${searchFromDate?.toLocal().toString().split(' ')[0]}",
                ),
              ),
              TextButton(
                onPressed: () => _selectSearchDate(context, false),
                child: Text(
                  "To: ${searchToDate?.toLocal().toString().split(' ')[0]}",
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(hintText: "Search by particular"),
                  onChanged: (val) {
                    searchParticular = val;
                    _fetchEntries();
                  },
                ),
              ),
              SizedBox(width: 10),
              ElevatedButton(onPressed: _fetchEntries, child: Text("Search")),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  // Add print logic here
                },
                child: Text("Print"),
              ),
            ],
          ),
        ),

        SizedBox(height: 10),

        // Opening Balance Display
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "Opening Balance: ₹${openingBalance.toStringAsFixed(2)}",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Divider(),

        // List of entries
        Expanded(
          child:
              cashbookEntries.isEmpty
                  ? Center(child: Text("No entries found."))
                  : ListView.builder(
                    itemCount: cashbookEntries.length,
                    itemBuilder: (context, index) {
                      final entry = cashbookEntries[index];
                      return ListTile(
                        title: Text(
                          "${entry['particular']} (${entry['transaction_type']})",
                        ),
                        subtitle: Text(entry['description'] ?? ''),
                        trailing: Text("₹${entry['amount']}"),
                        leading: Text(
                          entry['entry_date'].toString().split(' ')[0],
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }
}
