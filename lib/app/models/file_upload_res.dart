import 'dart:convert';
/// bytes : 1572038
/// created_at : 1777371861
/// expires_at : null
/// filename : "haai_finalui.png"
/// id : "file_0d9fad70-0440-4dc7-9f07-27145b851b09"
/// object : "file"
/// purpose : "assistants"

FileUploadRes fileUploadResFromJson(String str) => FileUploadRes.fromJson(json.decode(str));
String fileUploadResToJson(FileUploadRes data) => json.encode(data.toJson());
class FileUploadRes {
  FileUploadRes({
      num? bytes, 
      num? createdAt, 
      dynamic expiresAt, 
      String? filename, 
      String? id, 
      String? object, 
      String? purpose,}){
    _bytes = bytes;
    _createdAt = createdAt;
    _expiresAt = expiresAt;
    _filename = filename;
    _id = id;
    _object = object;
    _purpose = purpose;
}

  FileUploadRes.fromJson(dynamic json) {
    _bytes = json['bytes'];
    _createdAt = json['created_at'];
    _expiresAt = json['expires_at'];
    _filename = json['filename'];
    _id = json['id'];
    _object = json['object'];
    _purpose = json['purpose'];
  }
  num? _bytes;
  num? _createdAt;
  dynamic _expiresAt;
  String? _filename;
  String? _id;
  String? _object;
  String? _purpose;
FileUploadRes copyWith({  num? bytes,
  num? createdAt,
  dynamic expiresAt,
  String? filename,
  String? id,
  String? object,
  String? purpose,
}) => FileUploadRes(  bytes: bytes ?? _bytes,
  createdAt: createdAt ?? _createdAt,
  expiresAt: expiresAt ?? _expiresAt,
  filename: filename ?? _filename,
  id: id ?? _id,
  object: object ?? _object,
  purpose: purpose ?? _purpose,
);
  num? get bytes => _bytes;
  num? get createdAt => _createdAt;
  dynamic get expiresAt => _expiresAt;
  String? get filename => _filename;
  String? get id => _id;
  String? get object => _object;
  String? get purpose => _purpose;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bytes'] = _bytes;
    map['created_at'] = _createdAt;
    map['expires_at'] = _expiresAt;
    map['filename'] = _filename;
    map['id'] = _id;
    map['object'] = _object;
    map['purpose'] = _purpose;
    return map;
  }

}