class MessageModel {
  final int? id;
  final String text;
  final String sender; // 'user' or 'ai'
  final DateTime timestamp;
  final String? attachmentPath;
  final String? fileId;

  MessageModel({
    this.id,
    required this.text,
    required this.sender,
    required this.timestamp,
    this.attachmentPath,
    this.fileId,
  });

  Map<String, dynamic> toMap(int chatId) {
    return {
      'chat_id': chatId,
      'text': text,
      'sender': sender,
      'timestamp': timestamp.toIso8601String(),
      'attachment_path': attachmentPath,
      'file_id': fileId,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'],
      text: map['text'],
      sender: map['sender'],
      timestamp: DateTime.parse(map['timestamp']),
      attachmentPath: map['attachment_path'],
      fileId: map['file_id'],
    );
  }
}
