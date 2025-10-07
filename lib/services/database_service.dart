import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import '../models/tourist_place.dart';
import '../models/ticket.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'gujarat_tourist.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  static Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tourist_places(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        location TEXT NOT NULL,
        price REAL NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tickets(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ticketNumber TEXT NOT NULL UNIQUE,
        userId INTEGER NOT NULL,
        placeId INTEGER NOT NULL,
        placeName TEXT NOT NULL,
        visitDate TEXT NOT NULL,
        price REAL NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id),
        FOREIGN KEY (placeId) REFERENCES tourist_places (id)
      )
    ''');

    // Insert sample tourist places
    await db.insert('tourist_places', {
      'name': 'Statue of Unity',
      'description': 'World\'s tallest statue dedicated to Sardar Vallabhbhai Patel',
      'location': 'Kevadia',
      'price': 150.0
    });

    await db.insert('tourist_places', {
      'name': 'Somnath Temple',
      'description': 'One of the twelve Jyotirlinga shrines of Shiva',
      'location': 'Somnath',
      'price': 0.0
    });

    await db.insert('tourist_places', {
      'name': 'Gir National Park',
      'description': 'Home to Asiatic lions and diverse wildlife',
      'location': 'Gir',
      'price': 300.0
    });

    await db.insert('tourist_places', {
      'name': 'Rann of Kutch',
      'description': 'White salt desert and cultural festival destination',
      'location': 'Kutch',
      'price': 200.0
    });

    await db.insert('tourist_places', {
      'name': 'Dwarka',
      'description': 'Ancient city and Krishna\'s kingdom',
      'location': 'Dwarka',
      'price': 50.0
    });
  }

  // User operations
  static Future<int> insertUser(User user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  static Future<User?> getUser(String email, String password) async {
    final db = await database;
    final maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  // Tourist places operations
  static Future<List<TouristPlace>> getAllPlaces() async {
    final db = await database;
    final maps = await db.query('tourist_places');
    return List.generate(maps.length, (i) => TouristPlace.fromMap(maps[i]));
  }

  // Ticket operations
  static Future<int> insertTicket(Ticket ticket) async {
    final db = await database;
    return await db.insert('tickets', ticket.toMap());
  }

  static Future<List<Ticket>> getUserTickets(int userId) async {
    final db = await database;
    final maps = await db.query(
      'tickets',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return List.generate(maps.length, (i) => Ticket.fromMap(maps[i]));
  }
}