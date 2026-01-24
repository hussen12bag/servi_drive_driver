import 'dart:convert';
/// _id : "507f1f77bcf86cd799439011"
/// userId : "507f1f77bcf86cd799439012"
/// carBrand : "Toyota"
/// carCondition : "Excellent"
/// numberOfSeats : 4
/// plateNumber : "ABC-123"
/// carImages : ["https://res.cloudinary.com/example/image/upload/v123456789/car1.jpg","https://res.cloudinary.com/example/image/upload/v123456789/car2.jpg"]
/// createdAt : "2024-01-15T10:30:00.000Z"
/// updatedAt : "2024-01-15T10:30:00.000Z"

ProfileResponseEntity profileResponseEntityFromJson(String str) => ProfileResponseEntity.fromJson(json.decode(str));
String profileResponseEntityToJson(ProfileResponseEntity data) => json.encode(data.toJson());
class ProfileResponseEntity {
  ProfileResponseEntity({
      String? id, 
      String? userId, 
      String? carBrand, 
      String? carCondition, 
      num? numberOfSeats, 
      String? plateNumber, 
      List<String>? carImages, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _userId = userId;
    _carBrand = carBrand;
    _carCondition = carCondition;
    _numberOfSeats = numberOfSeats;
    _plateNumber = plateNumber;
    _carImages = carImages;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  ProfileResponseEntity.fromJson(dynamic json) {
    _id = json['_id'];
    _userId = json['userId'];
    _carBrand = json['carBrand'];
    _carCondition = json['carCondition'];
    _numberOfSeats = json['numberOfSeats'];
    _plateNumber = json['plateNumber'];
    _carImages = json['carImages'] != null ? json['carImages'].cast<String>() : [];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
  }
  String? _id;
  String? _userId;
  String? _carBrand;
  String? _carCondition;
  num? _numberOfSeats;
  String? _plateNumber;
  List<String>? _carImages;
  String? _createdAt;
  String? _updatedAt;
ProfileResponseEntity copyWith({  String? id,
  String? userId,
  String? carBrand,
  String? carCondition,
  num? numberOfSeats,
  String? plateNumber,
  List<String>? carImages,
  String? createdAt,
  String? updatedAt,
}) => ProfileResponseEntity(  id: id ?? _id,
  userId: userId ?? _userId,
  carBrand: carBrand ?? _carBrand,
  carCondition: carCondition ?? _carCondition,
  numberOfSeats: numberOfSeats ?? _numberOfSeats,
  plateNumber: plateNumber ?? _plateNumber,
  carImages: carImages ?? _carImages,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
);
  String? get id => _id;
  String? get userId => _userId;
  String? get carBrand => _carBrand;
  String? get carCondition => _carCondition;
  num? get numberOfSeats => _numberOfSeats;
  String? get plateNumber => _plateNumber;
  List<String>? get carImages => _carImages;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['userId'] = _userId;
    map['carBrand'] = _carBrand;
    map['carCondition'] = _carCondition;
    map['numberOfSeats'] = _numberOfSeats;
    map['plateNumber'] = _plateNumber;
    map['carImages'] = _carImages;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    return map;
  }

}