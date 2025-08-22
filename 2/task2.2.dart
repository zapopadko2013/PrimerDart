/// Item in a chat.
abstract class ChatItem {}

/// [ChatItem] representing a text message.
class ChatMessage extends ChatItem {}

/// [ChatItem] representing a call.
class ChatCall extends ChatItem {}

/// [ChatItem] representing an action happened in a chat.
class ChatInfo extends ChatItem {}

/// [ChatItem] representing a forwarded message.
class ChatForward extends ChatItem {}

/// Quote of a [ChatItem].
abstract class ChatItemQuote {
  const ChatItemQuote({
    required this.original,
    required this.at,
  });

  /// Constructs a [ChatItemQuote] from the provided [item].
  factory ChatItemQuote.from(ChatItem item) {
    final now = DateTime.now();
    if (item is ChatMessage) return ChatMessageQuote(original: item, at: now);
    if (item is ChatCall) return ChatCallQuote(original: item, at: now);
    if (item is ChatInfo) return ChatInfoQuote(original: item, at: now);
    if (item is ChatForward) return ChatForwardQuote(original: item, at: now);

    throw ArgumentError.value(item, 'item', 'Unsupported ChatItem type');
  }

  /// Quoted [ChatItem] itself.
  final ChatItem original;

  /// [DateTime] when this [ChatItemQuote] was created.
  final DateTime at;
}

/// [ChatItemQuote] of a [ChatMessage].
class ChatMessageQuote extends ChatItemQuote {
  const ChatMessageQuote({required super.original, required super.at});
}

/// [ChatItemQuote] of a [ChatCall].
class ChatCallQuote extends ChatItemQuote {
  const ChatCallQuote({required super.original, required super.at});
}

/// [ChatItemQuote] of a [ChatInfo].
class ChatInfoQuote extends ChatItemQuote {
  const ChatInfoQuote({required super.original, required super.at});
}

/// [ChatItemQuote] of a [ChatForward].
class ChatForwardQuote extends ChatItemQuote {
  const ChatForwardQuote({required super.original, required super.at});
}

void main() {
  final message = ChatMessage();
  final call = ChatCall();

  final quote1 = ChatItemQuote.from(message);
  final quote2 = ChatItemQuote.from(call);

  print(quote1.runtimeType); // ChatMessageQuote
  print(quote2.runtimeType); // ChatCallQuote
  print(quote1.at); // Дата и время создания
}
