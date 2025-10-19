import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class BackupHelper {
  static Future<String> getDbPath() async {
    final dir = await getApplicationDocumentsDirectory();
    return p.join(
      dir.path,
      "testwell_database.db",
    ); // Replace with your actual db name
  }

  static Future<void> backupDatabase(String backupDirPath) async {
    final dbPath = await getDbPath();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final backupPath = p.join(backupDirPath, "testwell_backup_$timestamp.db");

    final dbFile = File(dbPath);
    final backupFile = File(backupPath);
    await backupFile.writeAsBytes(await dbFile.readAsBytes());
  }

  static Future<void> restoreDatabase(String backupFilePath) async {
    final dbPath = await getDbPath();
    final backupFile = File(backupFilePath);
    final dbFile = File(dbPath);

    await dbFile.writeAsBytes(await backupFile.readAsBytes(), flush: true);
  }
}
