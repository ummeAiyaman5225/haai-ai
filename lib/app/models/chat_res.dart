import 'dart:convert';
/// id : "cc4aa23b-8e36-61c8-cba8-556dbc5f6fa4"
/// object : "chat.completion"
/// created : 1777442117
/// model : "grok-3"
/// choices : [{"index":0,"message":{"role":"assistant","content":"Hey there! I'm doing great, thanks for asking—just chilling in the digital world, ready to help out. How about you, what's on your mind today?","refusal":null},"finish_reason":"stop"}]
/// usage : {"prompt_tokens":12,"completion_tokens":32,"total_tokens":44,"prompt_tokens_details":{"text_tokens":12,"audio_tokens":0,"image_tokens":0,"cached_tokens":3},"completion_tokens_details":{"reasoning_tokens":0,"audio_tokens":0,"accepted_prediction_tokens":0,"rejected_prediction_tokens":0},"num_sources_used":0,"cost_in_usd_ticks":5092500}
/// system_fingerprint : "fp_879c9fd1f9"

ChatRes chatResFromJson(String str) => ChatRes.fromJson(json.decode(str));
String chatResToJson(ChatRes data) => json.encode(data.toJson());
class ChatRes {
  ChatRes({
      String? id, 
      String? object, 
      num? created, 
      String? model, 
      List<Choices>? choices, 
      Usage? usage, 
      String? systemFingerprint,}){
    _id = id;
    _object = object;
    _created = created;
    _model = model;
    _choices = choices;
    _usage = usage;
    _systemFingerprint = systemFingerprint;
}

  ChatRes.fromJson(dynamic json) {
    _id = json['id'];
    _object = json['object'];
    _created = json['created'];
    _model = json['model'];
    if (json['choices'] != null) {
      _choices = [];
      json['choices'].forEach((v) {
        _choices?.add(Choices.fromJson(v));
      });
    }
    _usage = json['usage'] != null ? Usage.fromJson(json['usage']) : null;
    _systemFingerprint = json['system_fingerprint'];
  }
  String? _id;
  String? _object;
  num? _created;
  String? _model;
  List<Choices>? _choices;
  Usage? _usage;
  String? _systemFingerprint;
ChatRes copyWith({  String? id,
  String? object,
  num? created,
  String? model,
  List<Choices>? choices,
  Usage? usage,
  String? systemFingerprint,
}) => ChatRes(  id: id ?? _id,
  object: object ?? _object,
  created: created ?? _created,
  model: model ?? _model,
  choices: choices ?? _choices,
  usage: usage ?? _usage,
  systemFingerprint: systemFingerprint ?? _systemFingerprint,
);
  String? get id => _id;
  String? get object => _object;
  num? get created => _created;
  String? get model => _model;
  List<Choices>? get choices => _choices;
  Usage? get usage => _usage;
  String? get systemFingerprint => _systemFingerprint;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['object'] = _object;
    map['created'] = _created;
    map['model'] = _model;
    if (_choices != null) {
      map['choices'] = _choices?.map((v) => v.toJson()).toList();
    }
    if (_usage != null) {
      map['usage'] = _usage?.toJson();
    }
    map['system_fingerprint'] = _systemFingerprint;
    return map;
  }

}

/// prompt_tokens : 12
/// completion_tokens : 32
/// total_tokens : 44
/// prompt_tokens_details : {"text_tokens":12,"audio_tokens":0,"image_tokens":0,"cached_tokens":3}
/// completion_tokens_details : {"reasoning_tokens":0,"audio_tokens":0,"accepted_prediction_tokens":0,"rejected_prediction_tokens":0}
/// num_sources_used : 0
/// cost_in_usd_ticks : 5092500

Usage usageFromJson(String str) => Usage.fromJson(json.decode(str));
String usageToJson(Usage data) => json.encode(data.toJson());
class Usage {
  Usage({
      num? promptTokens, 
      num? completionTokens, 
      num? totalTokens, 
      PromptTokensDetails? promptTokensDetails, 
      CompletionTokensDetails? completionTokensDetails, 
      num? numSourcesUsed, 
      num? costInUsdTicks,}){
    _promptTokens = promptTokens;
    _completionTokens = completionTokens;
    _totalTokens = totalTokens;
    _promptTokensDetails = promptTokensDetails;
    _completionTokensDetails = completionTokensDetails;
    _numSourcesUsed = numSourcesUsed;
    _costInUsdTicks = costInUsdTicks;
}

  Usage.fromJson(dynamic json) {
    _promptTokens = json['prompt_tokens'];
    _completionTokens = json['completion_tokens'];
    _totalTokens = json['total_tokens'];
    _promptTokensDetails = json['prompt_tokens_details'] != null ? PromptTokensDetails.fromJson(json['prompt_tokens_details']) : null;
    _completionTokensDetails = json['completion_tokens_details'] != null ? CompletionTokensDetails.fromJson(json['completion_tokens_details']) : null;
    _numSourcesUsed = json['num_sources_used'];
    _costInUsdTicks = json['cost_in_usd_ticks'];
  }
  num? _promptTokens;
  num? _completionTokens;
  num? _totalTokens;
  PromptTokensDetails? _promptTokensDetails;
  CompletionTokensDetails? _completionTokensDetails;
  num? _numSourcesUsed;
  num? _costInUsdTicks;
Usage copyWith({  num? promptTokens,
  num? completionTokens,
  num? totalTokens,
  PromptTokensDetails? promptTokensDetails,
  CompletionTokensDetails? completionTokensDetails,
  num? numSourcesUsed,
  num? costInUsdTicks,
}) => Usage(  promptTokens: promptTokens ?? _promptTokens,
  completionTokens: completionTokens ?? _completionTokens,
  totalTokens: totalTokens ?? _totalTokens,
  promptTokensDetails: promptTokensDetails ?? _promptTokensDetails,
  completionTokensDetails: completionTokensDetails ?? _completionTokensDetails,
  numSourcesUsed: numSourcesUsed ?? _numSourcesUsed,
  costInUsdTicks: costInUsdTicks ?? _costInUsdTicks,
);
  num? get promptTokens => _promptTokens;
  num? get completionTokens => _completionTokens;
  num? get totalTokens => _totalTokens;
  PromptTokensDetails? get promptTokensDetails => _promptTokensDetails;
  CompletionTokensDetails? get completionTokensDetails => _completionTokensDetails;
  num? get numSourcesUsed => _numSourcesUsed;
  num? get costInUsdTicks => _costInUsdTicks;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['prompt_tokens'] = _promptTokens;
    map['completion_tokens'] = _completionTokens;
    map['total_tokens'] = _totalTokens;
    if (_promptTokensDetails != null) {
      map['prompt_tokens_details'] = _promptTokensDetails?.toJson();
    }
    if (_completionTokensDetails != null) {
      map['completion_tokens_details'] = _completionTokensDetails?.toJson();
    }
    map['num_sources_used'] = _numSourcesUsed;
    map['cost_in_usd_ticks'] = _costInUsdTicks;
    return map;
  }

}

/// reasoning_tokens : 0
/// audio_tokens : 0
/// accepted_prediction_tokens : 0
/// rejected_prediction_tokens : 0

CompletionTokensDetails completionTokensDetailsFromJson(String str) => CompletionTokensDetails.fromJson(json.decode(str));
String completionTokensDetailsToJson(CompletionTokensDetails data) => json.encode(data.toJson());
class CompletionTokensDetails {
  CompletionTokensDetails({
      num? reasoningTokens, 
      num? audioTokens, 
      num? acceptedPredictionTokens, 
      num? rejectedPredictionTokens,}){
    _reasoningTokens = reasoningTokens;
    _audioTokens = audioTokens;
    _acceptedPredictionTokens = acceptedPredictionTokens;
    _rejectedPredictionTokens = rejectedPredictionTokens;
}

  CompletionTokensDetails.fromJson(dynamic json) {
    _reasoningTokens = json['reasoning_tokens'];
    _audioTokens = json['audio_tokens'];
    _acceptedPredictionTokens = json['accepted_prediction_tokens'];
    _rejectedPredictionTokens = json['rejected_prediction_tokens'];
  }
  num? _reasoningTokens;
  num? _audioTokens;
  num? _acceptedPredictionTokens;
  num? _rejectedPredictionTokens;
CompletionTokensDetails copyWith({  num? reasoningTokens,
  num? audioTokens,
  num? acceptedPredictionTokens,
  num? rejectedPredictionTokens,
}) => CompletionTokensDetails(  reasoningTokens: reasoningTokens ?? _reasoningTokens,
  audioTokens: audioTokens ?? _audioTokens,
  acceptedPredictionTokens: acceptedPredictionTokens ?? _acceptedPredictionTokens,
  rejectedPredictionTokens: rejectedPredictionTokens ?? _rejectedPredictionTokens,
);
  num? get reasoningTokens => _reasoningTokens;
  num? get audioTokens => _audioTokens;
  num? get acceptedPredictionTokens => _acceptedPredictionTokens;
  num? get rejectedPredictionTokens => _rejectedPredictionTokens;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['reasoning_tokens'] = _reasoningTokens;
    map['audio_tokens'] = _audioTokens;
    map['accepted_prediction_tokens'] = _acceptedPredictionTokens;
    map['rejected_prediction_tokens'] = _rejectedPredictionTokens;
    return map;
  }

}

/// text_tokens : 12
/// audio_tokens : 0
/// image_tokens : 0
/// cached_tokens : 3

PromptTokensDetails promptTokensDetailsFromJson(String str) => PromptTokensDetails.fromJson(json.decode(str));
String promptTokensDetailsToJson(PromptTokensDetails data) => json.encode(data.toJson());
class PromptTokensDetails {
  PromptTokensDetails({
      num? textTokens, 
      num? audioTokens, 
      num? imageTokens, 
      num? cachedTokens,}){
    _textTokens = textTokens;
    _audioTokens = audioTokens;
    _imageTokens = imageTokens;
    _cachedTokens = cachedTokens;
}

  PromptTokensDetails.fromJson(dynamic json) {
    _textTokens = json['text_tokens'];
    _audioTokens = json['audio_tokens'];
    _imageTokens = json['image_tokens'];
    _cachedTokens = json['cached_tokens'];
  }
  num? _textTokens;
  num? _audioTokens;
  num? _imageTokens;
  num? _cachedTokens;
PromptTokensDetails copyWith({  num? textTokens,
  num? audioTokens,
  num? imageTokens,
  num? cachedTokens,
}) => PromptTokensDetails(  textTokens: textTokens ?? _textTokens,
  audioTokens: audioTokens ?? _audioTokens,
  imageTokens: imageTokens ?? _imageTokens,
  cachedTokens: cachedTokens ?? _cachedTokens,
);
  num? get textTokens => _textTokens;
  num? get audioTokens => _audioTokens;
  num? get imageTokens => _imageTokens;
  num? get cachedTokens => _cachedTokens;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['text_tokens'] = _textTokens;
    map['audio_tokens'] = _audioTokens;
    map['image_tokens'] = _imageTokens;
    map['cached_tokens'] = _cachedTokens;
    return map;
  }

}

/// index : 0
/// message : {"role":"assistant","content":"Hey there! I'm doing great, thanks for asking—just chilling in the digital world, ready to help out. How about you, what's on your mind today?","refusal":null}
/// finish_reason : "stop"

Choices choicesFromJson(String str) => Choices.fromJson(json.decode(str));
String choicesToJson(Choices data) => json.encode(data.toJson());
class Choices {
  Choices({
      num? index, 
      Message? message, 
      String? finishReason,}){
    _index = index;
    _message = message;
    _finishReason = finishReason;
}

  Choices.fromJson(dynamic json) {
    _index = json['index'];
    _message = json['message'] != null ? Message.fromJson(json['message']) : null;
    _finishReason = json['finish_reason'];
  }
  num? _index;
  Message? _message;
  String? _finishReason;
Choices copyWith({  num? index,
  Message? message,
  String? finishReason,
}) => Choices(  index: index ?? _index,
  message: message ?? _message,
  finishReason: finishReason ?? _finishReason,
);
  num? get index => _index;
  Message? get message => _message;
  String? get finishReason => _finishReason;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['index'] = _index;
    if (_message != null) {
      map['message'] = _message?.toJson();
    }
    map['finish_reason'] = _finishReason;
    return map;
  }

}

/// role : "assistant"
/// content : "Hey there! I'm doing great, thanks for asking—just chilling in the digital world, ready to help out. How about you, what's on your mind today?"
/// refusal : null

Message messageFromJson(String str) => Message.fromJson(json.decode(str));
String messageToJson(Message data) => json.encode(data.toJson());
class Message {
  Message({
      String? role, 
      String? content, 
      dynamic refusal,}){
    _role = role;
    _content = content;
    _refusal = refusal;
}

  Message.fromJson(dynamic json) {
    _role = json['role'];
    _content = json['content'];
    _refusal = json['refusal'];
  }
  String? _role;
  String? _content;
  dynamic _refusal;
Message copyWith({  String? role,
  String? content,
  dynamic refusal,
}) => Message(  role: role ?? _role,
  content: content ?? _content,
  refusal: refusal ?? _refusal,
);
  String? get role => _role;
  String? get content => _content;
  dynamic get refusal => _refusal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['role'] = _role;
    map['content'] = _content;
    map['refusal'] = _refusal;
    return map;
  }

}