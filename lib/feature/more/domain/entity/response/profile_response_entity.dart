import 'dart:convert';
/// _id : "697354966ef2ae546773c049"
/// userId : {"_id":"6960f6ab565017dee97b4655","phoneNumber":"+963937916354","username":"hsen","fullName":"hussaen","password":"$2b$10$QMtjrfRIEFo6idsWL.OFne5ew/7pkCrGO31LUa9SGBWs25ld9jRy2","gender":"Male","dateOfBirth":"2000-12-31T22:00:00.000Z","email":"hussenbatghdadi2000@gmail.com","role":"Driver","tickets":0,"isPhoneVerified":true,"createdAt":"2026-01-09T12:38:03.222Z","updatedAt":"2026-01-24T14:37:57.911Z","__v":0,"lastLogin":"2026-01-23T09:59:15.087Z","image":"https://res.cloudinary.com/do0nbsz3g/image/upload/v1769265477/users/s7a0tx2wkbkmfgdrezn2.jpg"}
/// carBrand : "ww"
/// carCondition : "ww"
/// numberOfSeats : 55
/// plateNumber : "cc"
/// carImages : []
/// createdAt : "2026-01-23T10:59:34.334Z"
/// updatedAt : "2026-01-23T10:59:34.334Z"
/// __v : 0

ProfileResponseEntity profileResponseEntityFromJson(String str) => ProfileResponseEntity.fromJson(json.decode(str));
String profileResponseEntityToJson(ProfileResponseEntity data) => json.encode(data.toJson());
class ProfileResponseEntity {
  ProfileResponseEntity({
      String? id, 
      UserId? userId, 
      String? carBrand, 
      String? carCondition, 
      num? numberOfSeats, 
      String? plateNumber, 
      List<dynamic>? carImages, 
      String? createdAt, 
      String? updatedAt, 
      num? v,}){
    _id = id;
    _userId = userId;
    _carBrand = carBrand;
    _carCondition = carCondition;
    _numberOfSeats = numberOfSeats;
    _plateNumber = plateNumber;
    _carImages = carImages;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _v = v;
}

  ProfileResponseEntity.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    _carBrand = json['carBrand'];
    _carCondition = json['carCondition'];
    _numberOfSeats = json['numberOfSeats'];
    _plateNumber = json['plateNumber'];
    // if (json['carImages'] != null) {
    //   _carImages = [];
    //   json['carImages'].forEach((v) {
    //     _carImages?.add(Dynamic.fromJson(v));
    //   });
    // }
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _v = json['__v'];
  }
  String? _id;
  UserId? _userId;
  String? _carBrand;
  String? _carCondition;
  num? _numberOfSeats;
  String? _plateNumber;
  List<dynamic>? _carImages;
  String? _createdAt;
  String? _updatedAt;
  num? _v;
ProfileResponseEntity copyWith({  String? id,
  UserId? userId,
  String? carBrand,
  String? carCondition,
  num? numberOfSeats,
  String? plateNumber,
  List<dynamic>? carImages,
  String? createdAt,
  String? updatedAt,
  num? v,
}) => ProfileResponseEntity(  id: id ?? _id,
  userId: userId ?? _userId,
  carBrand: carBrand ?? _carBrand,
  carCondition: carCondition ?? _carCondition,
  numberOfSeats: numberOfSeats ?? _numberOfSeats,
  plateNumber: plateNumber ?? _plateNumber,
  carImages: carImages ?? _carImages,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  v: v ?? _v,
);
  String? get id => _id;
  UserId? get userId => _userId;
  String? get carBrand => _carBrand;
  String? get carCondition => _carCondition;
  num? get numberOfSeats => _numberOfSeats;
  String? get plateNumber => _plateNumber;
  List<dynamic>? get carImages => _carImages;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get v => _v;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    if (_userId != null) {
      map['userId'] = _userId?.toJson();
    }
    map['carBrand'] = _carBrand;
    map['carCondition'] = _carCondition;
    map['numberOfSeats'] = _numberOfSeats;
    map['plateNumber'] = _plateNumber;
    if (_carImages != null) {
      map['carImages'] = _carImages?.map((v) => v.toJson()).toList();
    }
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['__v'] = _v;
    return map;
  }

}

/// _id : "6960f6ab565017dee97b4655"
/// phoneNumber : "+963937916354"
/// username : "hsen"
/// fullName : "hussaen"
/// password : "$2b$10$QMtjrfRIEFo6idsWL.OFne5ew/7pkCrGO31LUa9SGBWs25ld9jRy2"
/// gender : "Male"
/// dateOfBirth : "2000-12-31T22:00:00.000Z"
/// email : "hussenbatghdadi2000@gmail.com"
/// role : "Driver"
/// tickets : 0
/// isPhoneVerified : true
/// createdAt : "2026-01-09T12:38:03.222Z"
/// updatedAt : "2026-01-24T14:37:57.911Z"
/// __v : 0
/// lastLogin : "2026-01-23T09:59:15.087Z"
/// image : "https://res.cloudinary.com/do0nbsz3g/image/upload/v1769265477/users/s7a0tx2wkbkmfgdrezn2.jpg"

UserId userIdFromJson(String str) => UserId.fromJson(json.decode(str));
String userIdToJson(UserId data) => json.encode(data.toJson());
class UserId {
  UserId({
      String? id, 
      String? phoneNumber, 
      String? username, 
      String? fullName, 
      String? password, 
      String? gender, 
      String? dateOfBirth, 
      String? email, 
      String? role, 
      num? tickets, 
      bool? isPhoneVerified, 
      String? createdAt, 
      String? updatedAt, 
      num? v, 
      String? lastLogin, 
      String? image,}){
    _id = id;
    _phoneNumber = phoneNumber;
    _username = username;
    _fullName = fullName;
    _password = password;
    _gender = gender;
    _dateOfBirth = dateOfBirth;
    _email = email;
    _role = role;
    _tickets = tickets;
    _isPhoneVerified = isPhoneVerified;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _v = v;
    _lastLogin = lastLogin;
    _image = image;
}

  UserId.fromJson(dynamic json) {
    _id = json['_id'];
    _phoneNumber = json['phoneNumber'];
    _username = json['username'];
    _fullName = json['fullName'];
    _password = json['password'];
    _gender = json['gender'];
    _dateOfBirth = json['dateOfBirth'];
    _email = json['email'];
    _role = json['role'];
    _tickets = json['tickets'];
    _isPhoneVerified = json['isPhoneVerified'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _v = json['__v'];
    _lastLogin = json['lastLogin'];
    _image = json['image'];
  }
  String? _id;
  String? _phoneNumber;
  String? _username;
  String? _fullName;
  String? _password;
  String? _gender;
  String? _dateOfBirth;
  String? _email;
  String? _role;
  num? _tickets;
  bool? _isPhoneVerified;
  String? _createdAt;
  String? _updatedAt;
  num? _v;
  String? _lastLogin;
  String? _image;
UserId copyWith({  String? id,
  String? phoneNumber,
  String? username,
  String? fullName,
  String? password,
  String? gender,
  String? dateOfBirth,
  String? email,
  String? role,
  num? tickets,
  bool? isPhoneVerified,
  String? createdAt,
  String? updatedAt,
  num? v,
  String? lastLogin,
  String? image,
}) => UserId(  id: id ?? _id,
  phoneNumber: phoneNumber ?? _phoneNumber,
  username: username ?? _username,
  fullName: fullName ?? _fullName,
  password: password ?? _password,
  gender: gender ?? _gender,
  dateOfBirth: dateOfBirth ?? _dateOfBirth,
  email: email ?? _email,
  role: role ?? _role,
  tickets: tickets ?? _tickets,
  isPhoneVerified: isPhoneVerified ?? _isPhoneVerified,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  v: v ?? _v,
  lastLogin: lastLogin ?? _lastLogin,
  image: image ?? _image,
);
  String? get id => _id;
  String? get phoneNumber => _phoneNumber;
  String? get username => _username;
  String? get fullName => _fullName;
  String? get password => _password;
  String? get gender => _gender;
  String? get dateOfBirth => _dateOfBirth;
  String? get email => _email;
  String? get role => _role;
  num? get tickets => _tickets;
  bool? get isPhoneVerified => _isPhoneVerified;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get v => _v;
  String? get lastLogin => _lastLogin;
  String? get image => _image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['phoneNumber'] = _phoneNumber;
    map['username'] = _username;
    map['fullName'] = _fullName;
    map['password'] = _password;
    map['gender'] = _gender;
    map['dateOfBirth'] = _dateOfBirth;
    map['email'] = _email;
    map['role'] = _role;
    map['tickets'] = _tickets;
    map['isPhoneVerified'] = _isPhoneVerified;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['__v'] = _v;
    map['lastLogin'] = _lastLogin;
    map['image'] = _image;
    return map;
  }

}