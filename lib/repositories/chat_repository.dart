import 'package:hive/hive.dart';

import '../models/message.dart';

class ChatRepository {
  static const String boxName = 'messages_box';

  Future<Box<Message>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<Message>(boxName);
    }
    return Hive.openBox<Message>(boxName);
  }

  Future<List<Message>> loadMessages() async {
    final box = await _openBox();
    return box.values.toList(growable: false);
  }

  Future<void> addMessage(Message message) async {
    final box = await _openBox();
    await box.add(message);
  }

  Future<void> clearAll() async {
    final box = await _openBox();
    await box.clear();
  }
}

