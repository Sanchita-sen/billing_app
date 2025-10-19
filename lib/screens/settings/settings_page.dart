import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:myapp/core/db/backup_helper.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // General Settings
  bool autoBackup = false;
  String databaseBackupPath = '';
  String billSno = '';
  bool enableQRCode = false;
  bool enableAgent = false;
  String exportPath = '';
  String whatsappInstanceId = '';
  String whatsappToken = '';
  String appPath = '';

  // Report Settings
  double topMargin = 10;
  double bottomMargin = 10;
  String dateFormat = 'dd-MM-yyyy';
  String letterpadType = 'Full';
  String headerPreference = 'Detailed';
  double parameterSpacing = 300;
  bool disableFooter = false;
  bool disableHighLowArrow = false;
  bool disableHighLowColor = false;

  String? letterheadHeader;
  String? letterheadFooter;
  String? rightSign;
  String? leftSign;

  void _pickPath(Function(String) onSelected) async {
    String? result = await FilePicker.platform.getDirectoryPath();
    if (result != null) onSelected(result);
  }

  void _pickImage(Function(String) onSelected) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) onSelected(result.files.single.path!);
  }

  void _saveSettings() {
    // Save settings to DB or shared preferences
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Settings Saved")));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Settings"),
          bottom: TabBar(tabs: [Tab(text: "General"), Tab(text: "Report")]),
        ),
        body: TabBarView(
          children: [_buildGeneralSettings(), _buildReportSettings()],
        ),
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: ListView(
        children: [
          SwitchListTile(
            title: Text("Auto Backup"),
            value: autoBackup,
            onChanged: (val) => setState(() => autoBackup = val),
          ),
          ListTile(
            title: Text("Database Backup Path: $databaseBackupPath"),
            trailing: Icon(Icons.folder),
            onTap:
                () => _pickPath(
                  (path) => setState(() => databaseBackupPath = path),
                ),
          ),
          TextField(
            decoration: InputDecoration(labelText: "Bill S.No."),
            onChanged: (val) => billSno = val,
          ),
          SwitchListTile(
            title: Text("Enable QR Code"),
            value: enableQRCode,
            onChanged: (val) => setState(() => enableQRCode = val),
          ),
          SwitchListTile(
            title: Text("Enable Agent / Collection Center"),
            value: enableAgent,
            onChanged: (val) => setState(() => enableAgent = val),
          ),
          ListTile(
            title: Text("Export Path: $exportPath"),
            trailing: Icon(Icons.folder),
            onTap: () => _pickPath((path) => setState(() => exportPath = path)),
          ),
          ListTile(
            title: Text("Manual Backup"),
            trailing: Icon(Icons.backup),
            onTap: () async {
              final result = await FilePicker.platform.getDirectoryPath();
              if (result != null) {
                await BackupHelper.backupDatabase(result);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Backup completed")));
              }
            },
          ),
          ListTile(
            title: Text("Restore from Backup"),
            trailing: Icon(Icons.restore),
            onTap: () async {
              final result = await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['db'],
              );
              if (result != null) {
                await BackupHelper.restoreDatabase(result.files.single.path!);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Database restored")));
              }
            },
          ),

          TextField(
            decoration: InputDecoration(labelText: "WhatsApp Instance ID"),
            onChanged: (val) => whatsappInstanceId = val,
          ),
          TextField(
            decoration: InputDecoration(labelText: "WhatsApp Access Token"),
            onChanged: (val) => whatsappToken = val,
          ),
          ListTile(
            title: Text("App Path: $appPath"),
            trailing: Icon(Icons.folder),
            onTap: () => _pickPath((path) => setState(() => appPath = path)),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _saveSettings,
            child: Text("Save Settings"),
          ),
        ],
      ),
    );
  }

  Widget _buildReportSettings() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: ListView(
        children: [
          TextField(
            decoration: InputDecoration(labelText: "Top Margin"),
            keyboardType: TextInputType.number,
            onChanged: (val) => topMargin = double.tryParse(val) ?? 10,
          ),
          TextField(
            decoration: InputDecoration(labelText: "Bottom Margin"),
            keyboardType: TextInputType.number,
            onChanged: (val) => bottomMargin = double.tryParse(val) ?? 10,
          ),
          DropdownButtonFormField(
            value: dateFormat,
            decoration: InputDecoration(labelText: "Date Format"),
            items:
                ['dd-MM-yyyy', 'MM/dd/yyyy']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
            onChanged: (val) => setState(() => dateFormat = val!),
          ),
          DropdownButtonFormField(
            value: letterpadType,
            decoration: InputDecoration(labelText: "Letterpad Type"),
            items:
                ['Full', 'Half']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
            onChanged: (val) => setState(() => letterpadType = val!),
          ),
          DropdownButtonFormField(
            value: headerPreference,
            decoration: InputDecoration(labelText: "Report Header Preference"),
            items:
                ['Detailed', 'Simple']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
            onChanged: (val) => setState(() => headerPreference = val!),
          ),
          TextField(
            decoration: InputDecoration(
              labelText: "Parameter Spacing (min. 300)",
            ),
            keyboardType: TextInputType.number,
            onChanged: (val) => parameterSpacing = double.tryParse(val) ?? 300,
          ),
          SwitchListTile(
            title: Text("Disable Footer"),
            value: disableFooter,
            onChanged: (val) => setState(() => disableFooter = val),
          ),
          SwitchListTile(
            title: Text("Disable High/Low Arrow"),
            value: disableHighLowArrow,
            onChanged: (val) => setState(() => disableHighLowArrow = val),
          ),
          SwitchListTile(
            title: Text("Disable High/Low Color"),
            value: disableHighLowColor,
            onChanged: (val) => setState(() => disableHighLowColor = val),
          ),
          ListTile(
            title: Text("Upload Letterhead Header"),
            trailing: Icon(Icons.image),
            onTap:
                () => _pickImage(
                  (path) => setState(() => letterheadHeader = path),
                ),
          ),
          ListTile(
            title: Text("Upload Letterhead Footer"),
            trailing: Icon(Icons.image),
            onTap:
                () => _pickImage(
                  (path) => setState(() => letterheadFooter = path),
                ),
          ),
          ListTile(
            title: Text("Upload Right Sign"),
            trailing: Icon(Icons.image),
            onTap: () => _pickImage((path) => setState(() => rightSign = path)),
          ),
          ListTile(
            title: Text("Upload Left Sign"),
            trailing: Icon(Icons.image),
            onTap: () => _pickImage((path) => setState(() => leftSign = path)),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _saveSettings,
            child: Text("Save Report Settings"),
          ),
        ],
      ),
    );
  }
}
