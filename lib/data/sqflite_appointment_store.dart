// import 'package:path/path.dart' as p;
// import 'package:sqflite/sqflite.dart';
// import '../contract/services.dart';
// import '../models/appointment.dart';
// import '../variant.dart';
//
// class SqfliteAppointmentStore implements AppointmentStore {
//   final DatabaseFactory _factory;
//   final String? _path;
//   Database? _db;
//
//   SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
//       : _factory = factory ?? databaseFactory,
//         _path = path;
//
//   Future<Database> get _database async {
//     if (_db != null && _db!.isOpen) return _db!;
//     final dbPath = _path ?? p.join(await getDatabasesPath(), 'medibook.db');
//     _db = await _factory.openDatabase(
//       dbPath,
//       options: OpenDatabaseOptions(
//         version: 1,
//         onCreate: (db, version) async {
//           await db.execute('''
//             CREATE TABLE appointments (
//               id INTEGER PRIMARY KEY AUTOINCREMENT,
//               doctorId INTEGER,
//               doctorName TEXT,
//               patientName TEXT,
//               phone TEXT,
//               date TEXT,
//               time TEXT,
//               userEmail TEXT
//             )
//           ''');
//         },
//       ),
//     );
//     return _db!;
//   }
//
//   @override
//   Future<int> insert(Appointment appointment) async {
//     final db = await _database;
//     return db.insert('appointments', appointment.toMap());
//   }
//
//   @override
//   Future<List<Appointment>> getAll() async {
//     final db = await _database;
//     final direction = sortNewestFirst ? 'DESC' : 'ASC';
//     final rows = await db.query(
//       'appointments',
//       orderBy: 'date $direction, time $direction, id $direction',
//     );
//     return rows.map((r) => Appointment.fromMap(r)).toList();
//   }
//
//   @override
//   Future<void> delete(int id) async {
//     final db = await _database;
//     await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
//   }
//
//   @override
//   Future<void> close() async {
//     await _db?.close();
//     _db = null;
//   }
// }