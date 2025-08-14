import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/message.dart';
import '../repositories/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  ChatViewModel({
    required ChatRepository repository,
  }) : _repository = repository;

  final ChatRepository _repository;

  final List<Message> _messages = <Message>[];
  List<Message> get messages => List.unmodifiable(_messages);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  static const List<String> _dummyReplies = <String>[
    'Hello!',
    'How are you?',
    'Nice to meet you.',
    'That sounds great!',
    'Tell me more.',
    'Can I help with anything?',
  ];

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    final loaded = await _repository.loadMessages();
    _messages
      ..clear()
      ..addAll(loaded);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendUserMessage(String text) async {
    if (text.trim().isEmpty) return;
    final userMessage = Message(
      text: text.trim(),
      timestamp: DateTime.now(),
      isUser: true,
    );
    _messages.add(userMessage);
    notifyListeners();
    await _repository.addMessage(userMessage);

    // simulate delay and reply
    unawaited(_simulateDummyReply());
  }

  Future<void> _simulateDummyReply() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    final reply = Message(
      text: _dummyReplies[(DateTime.now().millisecondsSinceEpoch) % _dummyReplies.length],
      timestamp: DateTime.now(),
      isUser: false,
    );
    _messages.add(reply);
    notifyListeners();
    await _repository.addMessage(reply);
  }
}

