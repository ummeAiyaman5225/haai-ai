import 'dart:convert';
/// model : "grok-3-latest"
/// messages : [{"role":"user","content":"Hello, how are you?"}]
/// temperature : 0.7
/// max_tokens : 1024

ChatReq chatReqFromJson(String str) => ChatReq.fromJson(json.decode(str));
String chatReqToJson(ChatReq data) => json.encode(data.toJson());
class ChatReq {
  ChatReq({
      String? model, 
      List<Messages>? messages, 
      num? temperature, 
      num? maxTokens,}){
    _model = model;
    _messages = messages;
    _temperature = temperature;
    _maxTokens = maxTokens;
}

  ChatReq.fromJson(dynamic json) {
    _model = json['model'];
    if (json['messages'] != null) {
      _messages = [];
      json['messages'].forEach((v) {
        _messages?.add(Messages.fromJson(v));
      });
    }
    _temperature = json['temperature'];
    _maxTokens = json['max_tokens'];
  }
  String? _model;
  List<Messages>? _messages;
  num? _temperature;
  num? _maxTokens;
ChatReq copyWith({  String? model,
  List<Messages>? messages,
  num? temperature,
  num? maxTokens,
}) => ChatReq(  model: model ?? _model,
  messages: messages ?? _messages,
  temperature: temperature ?? _temperature,
  maxTokens: maxTokens ?? _maxTokens,
);
  String? get model => _model;
  List<Messages>? get messages => _messages;
  num? get temperature => _temperature;
  num? get maxTokens => _maxTokens;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['model'] = _model;
    if (_messages != null) {
      map['messages'] = _messages?.map((v) => v.toJson()).toList();
    }
    map['temperature'] = _temperature;
    map['max_tokens'] = _maxTokens;
    return map;
  }

}

/// role : "user"
/// content : "Hello, how are you?"

Messages messagesFromJson(String str) => Messages.fromJson(json.decode(str));
String messagesToJson(Messages data) => json.encode(data.toJson());
class Messages {
  Messages({
      String? role, 
      String? content,}){
    _role = role;
    _content = content;
}

  Messages.fromJson(dynamic json) {
    _role = json['role'];
    _content = json['content'];
  }
  String? _role;
  String? _content;
Messages copyWith({  String? role,
  String? content,
}) => Messages(  role: role ?? _role,
  content: content ?? _content,
);
  String? get role => _role;
  String? get content => _content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['role'] = _role;
    map['content'] = _content;
    return map;
  }

}