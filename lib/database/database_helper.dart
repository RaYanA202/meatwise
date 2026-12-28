import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'db_schema.dart';
import 'db_seeder.dart';

/// Membuka (dan membuat saat pertama kali) database `meatwise.db`.
///
/// Riwayat versi skema:
///  * v1 — 3 hewan (Ayam, Sapi, Ikan), 16 potongan, 48 resep.
///  * v2 — tambah Bebek: 1 hewan, 5 potongan, 15 resep.
class DatabaseHelper {
  /// `factory` & `path` bisa diganti (mis. sqflite_common_ffi + in-memory
  /// untuk unit test). Default: factory sqflite & file `meatwise.db`.
  DatabaseHelper({this._factory, this._path});

  /// Instance yang dipakai aplikasi.
  static final DatabaseHelper instance = DatabaseHelper();

  static const String fileName = 'meatwise.db';
  static const int version = 2;

  final DatabaseFactory? _factory;
  final String? _path;
  Future<Database>? _database;

  Future<Database> get database => _database ??= _open();

  Future<Database> _open() async {
    final factory = _factory ?? databaseFactory;
    final path = _path ?? p.join(await factory.getDatabasesPath(), fileName);
    return factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: version,
        onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      ),
    );
  }

  /// Dijalankan sekali ketika file database belum ada (instalasi baru).
  static Future<void> _onCreate(Database db, int version) async {
    for (final statement in DbSchema.createStatements) {
      await db.execute(statement);
    }
    await DbSeeder.seed(db);
  }

  /// Dijalankan ketika `meatwise.db` lama (versi lebih rendah) sudah ada di
  /// perangkat. Hanya MENAMBAH data katalog; tabel `favorites` dan
  /// `shopping_items` milik user tidak disentuh. sqflite menjalankan
  /// callback ini di dalam satu transaksi, jadi gagal = rollback utuh.
  static Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await DbSeeder.seed(
        db,
        animalIds: {'bebek'},
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
  }

  Future<void> close() async {
    final pending = _database;
    _database = null;
    if (pending != null) await (await pending).close();
  }
}
