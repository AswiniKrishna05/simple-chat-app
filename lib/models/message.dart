import 'package:hive/hive.dart';

class Message {
  final String text;
  final DateTime timestamp;
  final bool isUser;

  const Message({
    required this.text,
    required this.timestamp,
    required this.isUser,
  });
}

class MessageAdapter extends TypeAdapter<Message> {
  @override
  final int typeId = 1;

  @override
  Message read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return Message(
      text: fields[0] as String,
      timestamp: fields[1] as DateTime,
      isUser: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Message obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.timestamp)
      ..writeByte(2)
      ..write(obj.isUser);
  }
}

