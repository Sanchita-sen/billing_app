import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:myapp/models/associate_model.dart';
import 'package:myapp/models/doctor_model.dart';
import 'package:myapp/models/entry_model.dart';
import 'package:myapp/models/lab_profile_model.dart';
import 'package:myapp/models/package_model.dart';
import 'package:myapp/models/patient_model.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../../models/test_model.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    // await databaseFactoryFfi.deleteDatabase(path);
    final path = join(await getDatabasesPath(), 'testwell.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT,
        name TEXT,
        shortcut TEXT,
        rate REAL
      );
    ''');
    await db.execute('''
      CREATE TABLE test_details (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        testId INTEGER,
        testName TEXT,
        specimen TEXT,
        result TEXT,
        unit TEXT,
        referenceRange TEXT,
        min REAL,
        max REAL,
        code TEXT
      );
    ''');
    await db.execute('''
  CREATE TABLE doctors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    qualification TEXT,
    contact TEXT,
    address TEXT
  );
''');
    await db.execute('''
  CREATE TABLE patients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    mobile TEXT,
    guardian TEXT,
    address TEXT,
    sex TEXT,
    age INTEGER,
    uhid TEXT
  );
''');
    await db.execute('''
  CREATE TABLE packages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    amount REAL,
    testIds TEXT
  );
''');
    //see
    // await db.insert(
    //   'packages',
    //   package.toMap(),
    //   conflictAlgorithm: ConflictAlgorithm.replace,
    // );

    await db.execute('''
  CREATE TABLE associates (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    hospital TEXT,
    contactNumber TEXT,
    address TEXT
  );
''');
    await db.execute('''
  CREATE TABLE entries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    patientName TEXT,
    gender TEXT,
    age INTEGER,
    mobile TEXT,
    address TEXT,
    uhid TEXT,
    doctor TEXT,
    associate TEXT,
    date TEXT,
    testList TEXT,
    package TEXT
  );
''');
    await db.execute('''
CREATE TABLE IF NOT EXISTS cashbook (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  entry_date TEXT NOT NULL,
  particular TEXT NOT NULL,
  description TEXT,
  amount REAL NOT NULL,
  transaction_type TEXT NOT NULL CHECK (transaction_type IN ('CR', 'DR'))
);
''');
    await db.execute('''
CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  contact TEXT
);
''');
    await db.execute('''
CREATE TABLE lab_profile (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  labName TEXT,
  address TEXT,
  contactNumber TEXT,
  regNumber TEXT,
  contactPerson TEXT,
  email TEXT,
  mobile TEXT
);

''');
    await db.execute('''
CREATE TABLE IF NOT EXISTS entry_tests (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  entry_id INTEGER,
  test_name TEXT,
  result TEXT,
  unit TEXT,
  reference_range TEXT,
  FOREIGN KEY (entry_id) REFERENCES entries(id)
)
''');
  }

  Future<int> insertTest(TestModel test) async {
    final dbClient = await db;
    int testId = await dbClient.insert('tests', test.toMap());
    for (var detail in test.details) {
      detail.testId = testId;
      await dbClient.insert('test_details', detail.toMap());
    }
    return testId;
  }

  Future<void> insertTestResult(
    int entryId,
    String testName,
    String result,
    String unit,
    String range,
  ) async {
    final dbClient = await db;
    await dbClient.insert('entry_tests', {
      'entry_id': entryId,
      'test_name': testName,
      'result': result,
      'unit': unit,
      'reference_range': range,
    });
  }

  Future<List<TestModel>> getAllTests() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> testMaps = await dbClient.query('tests');
    List<TestModel> tests = [];

    for (var test in testMaps) {
      final List<Map<String, dynamic>> detailMaps = await dbClient.query(
        'test_details',
        where: 'testId = ?',
        whereArgs: [test['id']],
      );
      tests.add(
        TestModel(
          id: test['id'],
          category: test['category'],
          name: test['name'],
          shortcut: test['shortcut'],
          rate: test['rate'],
          details:
              detailMaps
                  .map(
                    (d) => TestDetailModel(
                      id: d['id'],
                      testId: d['testId'],
                      testName: d['testName'],
                      specimen: d['specimen'],
                      result: d['result'],
                      unit: d['unit'],
                      referenceRange: d['referenceRange'],
                      min: d['min'],
                      max: d['max'],
                      code: d['code'],
                    ),
                  )
                  .toList(),
        ),
      );
    }

    return tests;
  }

  Future<int> insertDoctor(DoctorModel doctor) async {
    final dbClient = await db;
    return await dbClient.insert('doctors', doctor.toMap());
  }

  Future<List<DoctorModel>> getAllDoctors() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('doctors');
    return maps.map((map) => DoctorModel.fromMap(map)).toList();
  }

  Future<int> insertPatient(PatientModel patient) async {
    final dbClient = await db;
    return await dbClient.insert('patients', patient.toMap());
  }

  Future<List<PatientModel>> getAllPatients() async {
    final dbClient = await db;
    final maps = await dbClient.query('patients');
    return maps.map((map) => PatientModel.fromMap(map)).toList();
  }

  Future<int> insertPackage(PackageModel package) async {
    final dbClient = await db;
    return await dbClient.insert('packages', package.toMap());
  }

  // Future<void> insertPackage(PackageModel package) async {
  //   final dbClient = await db; // ← use the db getter you defined
  //   await dbClient.insert(
  //     'packages',
  //     package.toMap(),
  //     conflictAlgorithm: ConflictAlgorithm.replace,
  //   );
  // }

  // Future<List<PackageModel>> getAllPackages() async {
  //   final dbClient = await db;
  //   final maps = await dbClient.query('packages');
  //   return maps.map((map) => PackageModel.fromMap(map)).toList();
  // }

  Future<List<PackageModel>> getAllPackages() async {
    final dbClient = await db; // ← use the db getter you defined
    final result = await dbClient.query('packages');
    return result.map((map) => PackageModel.fromMap(map)).toList();
  }

  Future<int> insertAssociate(AssociateModel associate) async {
    final dbClient = await db;
    return await dbClient.insert('associates', associate.toMap());
  }

  Future<List<AssociateModel>> getAllAssociates() async {
    final dbClient = await db;
    final maps = await dbClient.query('associates');
    return maps.map((map) => AssociateModel.fromMap(map)).toList();
  }

  Future<int> insertEntry(EntryModel entry) async {
    final dbClient = await db;
    return await dbClient.insert('entries', entry.toMap());
  }

  Future<List<EntryModel>> getAllEntries() async {
    final dbClient = await db;
    final result = await dbClient.query('entries');
    return result.map((e) => EntryModel.fromMap(e)).toList();
  }

  getLabProfile() {}

  insertOrUpdateLabProfile(LabProfile profile) {}

  // Future<List<Map<String, dynamic>>> fetchAssociateReferralSummary(
  //   DateTime from,
  //   DateTime to,
  // ) async {
  //   final db = await database;
  //   final result = await db.rawQuery(
  //     '''
  //   SELECT a.name AS associate_name, COUNT(e.id) AS referral_count, SUM(e.total_amount) AS total_amount
  //   FROM entry_table e
  //   JOIN associate_table a ON e.associate_id = a.id
  //   WHERE date BETWEEN ? AND ?
  //   GROUP BY e.associate_id
  // ''',
  //     [from.toIso8601String(), to.toIso8601String()],
  //   );

  //   return result;
  // }
}

Future<List<Map<String, dynamic>>> fetchPaymentReceipts(
  DateTime from,
  DateTime to,
) async {
  final db = await DBHelper().db;

  final result = await db.rawQuery(
    '''
    SELECT e.date, p.name AS patient_name, p.uhid, e.total_amount
    FROM entry_table e
    JOIN patient_table p ON e.patient_id = p.id
    WHERE date BETWEEN ? AND ?
    ORDER BY date ASC
  ''',
    [from.toIso8601String(), to.toIso8601String()],
  );

  return result;
}

Future<List<Map<String, dynamic>>> fetchTestSummaryReport(
  DateTime from,
  DateTime to,
) async {
  final db = await DBHelper().db;

  final result = await db.rawQuery(
    '''
    SELECT t.name AS test_name, td.rate AS rate, COUNT(td.id) AS count,
           (td.rate * COUNT(td.id)) AS total_amount
    FROM test_detail_table td
    JOIN test_table t ON td.test_id = t.id
    JOIN entry_table e ON td.entry_id = e.id
    WHERE e.date BETWEEN ? AND ?
    GROUP BY td.test_id
    ORDER BY total_amount DESC
  ''',
    [from.toIso8601String(), to.toIso8601String()],
  );

  return result;
}

Future<List<Map<String, dynamic>>> fetchAssociateReferralSummary(
  DateTime from,
  DateTime to,
) async {
  final db = await DBHelper().db;

  final result = await db.rawQuery(
    '''
    SELECT a.name AS associate_name, COUNT(e.id) AS referral_count, SUM(e.total_amount) AS total_amount
    FROM entry_table e
    JOIN associate_table a ON e.associate_id = a.id
    WHERE date BETWEEN ? AND ?
    GROUP BY e.associate_id
  ''',
    [from.toIso8601String(), to.toIso8601String()],
  );

  return result;
}

Future<List<Map<String, dynamic>>> fetchDoctorReferralSummary(
  DateTime from,
  DateTime to,
) async {
  final db = await DBHelper().db;

  final result = await db.rawQuery(
    '''
    SELECT d.name AS doctor_name, COUNT(e.id) AS referral_count, SUM(e.total_amount) AS total_amount
    FROM entry_table e
    JOIN doctor_table d ON e.doctor_id = d.id
    WHERE date BETWEEN ? AND ?
    GROUP BY e.doctor_id
  ''',
    [from.toIso8601String(), to.toIso8601String()],
  );

  return result;
}

// Insert new cashbook entry
Future<void> insertCashbookEntry(Map<String, dynamic> entry) async {
  final db = await DBHelper().db;

  await db.insert('cashbook', entry);
}

// Fetch cashbook entries with optional filters
Future<List<Map<String, dynamic>>> fetchCashbookEntries(
  DateTime from,
  DateTime to,
  String particular,
) async {
  final db = await DBHelper().db;

  String query = '''
    SELECT * FROM cashbook 
    WHERE entry_date BETWEEN ? AND ?
  ''';

  List<dynamic> args = [from.toIso8601String(), to.toIso8601String()];

  if (particular.isNotEmpty) {
    query += ' AND particular LIKE ?';
    args.add('%$particular%');
  }

  query += ' ORDER BY entry_date DESC';

  return await db.rawQuery(query, args);
}

// Calculate opening balance till a date (for example from the beginning of year or app start)
Future<double> getOpeningBalance() async {
  final db = await DBHelper().db;

  final resultCr = await db.rawQuery(
    'SELECT SUM(amount) as totalCr FROM cashbook WHERE transaction_type = "CR"',
  );
  final resultDr = await db.rawQuery(
    'SELECT SUM(amount) as totalDr FROM cashbook WHERE transaction_type = "DR"',
  );

  double totalCr =
      resultCr[0]['totalCr'] != null
          ? double.parse(resultCr[0]['totalCr'].toString())
          : 0.0;
  double totalDr =
      resultDr[0]['totalDr'] != null
          ? double.parse(resultDr[0]['totalDr'].toString())
          : 0.0;

  return totalCr - totalDr;
}

// Hash password using SHA256
String hashPassword(String password) {
  final bytes = utf8.encode(password);
  final digest = sha256.convert(bytes);
  return digest.toString();
}

// Insert new user
Future<void> insertUser(
  String username,
  String password,
  String role,
  String contact,
) async {
  final db = await DBHelper().db;

  final hashedPassword = hashPassword(password);
  await db.insert('users', {
    'username': username,
    'password': hashedPassword,
    'role': role,
    'contact': contact,
  });
}

// Fetch all users
Future<List<Map<String, dynamic>>> fetchUsers() async {
  final db = await DBHelper().db;

  return await db.query('users', orderBy: 'username');
}

// Update user (password only if provided)
Future<void> updateUser(
  int id,
  String username,
  String password,
  String role,
  String contact,
) async {
  final db = await DBHelper().db;

  Map<String, dynamic> values = {
    'username': username,
    'role': role,
    'contact': contact,
  };
  if (password.isNotEmpty) {
    values['password'] = hashPassword(password);
  }

  await db.update('users', values, where: 'id = ?', whereArgs: [id]);
}

// Delete user
Future<void> deleteUser(int id) async {
  final db = await DBHelper().db;

  await db.delete('users', where: 'id = ?', whereArgs: [id]);
}

Future<LabProfile?> getLabProfile() async {
  final db = await DBHelper().db;

  final List<Map<String, dynamic>> maps = await db.query('lab_profile');
  if (maps.isNotEmpty) return LabProfile.fromMap(maps.first);
  return null;
}

// Future<void> insertOrUpdateLabProfile(LabProfile profile) async {
//   final db = await DBHelper().db;

//   await db.insert(
//     'lab_profile',
//     profile.toMap(),
//     conflictAlgorithm: ConflictAlgorithm.replace,
//   );
// }
Future<void> insertOrUpdateLabProfile(LabProfile profile) async {
  final db = await DBHelper().db;

  // Check if a profile already exists
  final existingProfiles = await db.query('lab_profile');

  if (existingProfiles.isEmpty) {
    // Insert new profile
    await db.insert(
      'lab_profile',
      profile.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  } else {
    // Update existing profile
    await db.update(
      'lab_profile',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [profile.id ?? 1], // Assuming single row with id = 1
    );
  }
}
