import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/message_model.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'haai.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE chats(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            created_at TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE messages(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            chat_id INTEGER,
            text TEXT,
            sender TEXT,
            timestamp TEXT,
            attachment_path TEXT,
            file_id TEXT,
            FOREIGN KEY (chat_id) REFERENCES chats (id) ON DELETE CASCADE
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE messages ADD COLUMN file_id TEXT;');
        }
      },
    );
  }

  static Future<int> createChat() async {
    final db = await database;
    return await db.insert('chats', {'created_at': DateTime.now().toIso8601String()});
  }

  static Future<void> insertMessage(int chatId, MessageModel message) async {
    final db = await database;
    await db.insert('messages', message.toMap(chatId));
  }

  static Future<List<Map<String, dynamic>>> getChats() async {
    final db = await database;
    return await db.rawQuery('''
      SELECT chats.*, 
      (SELECT text FROM messages WHERE chat_id = chats.id ORDER BY id ASC LIMIT 1) as first_message
      FROM chats 
      ORDER BY id DESC
    ''');
  }

  static Future<List<MessageModel>> getMessages(int chatId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'messages',
      where: 'chat_id = ?',
      whereArgs: [chatId],
      orderBy: 'timestamp ASC',
    );
    return List.generate(maps.length, (i) => MessageModel.fromMap(maps[i]));
  }
  
  static Future<void> deleteChat(int chatId) async {
    final db = await database;
    await db.delete('chats', where: 'id = ?', whereArgs: [chatId]);
  }
}
