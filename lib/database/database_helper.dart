import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'product.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Product(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        image TEXT NOT NULL,
        unitPrice REAL NOT NULL,
        quantity INTEGER NOT NULL,
        discountPercent REAL NOT NULL DEFAULT 0
      )
    ''');

    await db.insert('Product', {
      'name': 'iPhone 15',
      'image': 'https://picsum.photos/200/200?random=1',
      'unitPrice': 999.99,
      'quantity': 2,
      'discountPercent': 10,
    });
    await db.insert('Product', {
      'name': 'MacBook Pro',
      'image': 'https://picsum.photos/200/200?random=2',
      'unitPrice': 2499.99,
      'quantity': 1,
      'discountPercent': 5,
    });
    await db.insert('Product', {
      'name': 'AirPods Pro',
      'image': 'https://picsum.photos/200/200?random=3',
      'unitPrice': 249.99,
      'quantity': 3,
      'discountPercent': 15,
    });
    await db.insert('Product', {
      'name': 'iPad Air',
      'image': 'https://picsum.photos/200/200?random=4',
      'unitPrice': 599.99,
      'quantity': 1,
      'discountPercent': 0,
    });
  }
}
