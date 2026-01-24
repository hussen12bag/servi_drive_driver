import 'dart:convert';
/// carBrand : "Toyota"
/// carCondition : "Excellent"
/// numberOfSeats : 4
/// plateNumber : "ABC-123"
/// carImages : ["data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQ...","data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA..."]

EditProfileRequestEntity editProfileRequestEntityFromJson(String str) => EditProfileRequestEntity.fromJson(json.decode(str));
String editProfileRequestEntityToJson(EditProfileRequestEntity data) => json.encode(data.toJson());
class EditProfileRequestEntity {
  EditProfileRequestEntity({
      String? carBrand, 
      String? carCondition, 
      num? numberOfSeats, 
      String? plateNumber, 
      List<String>? carImages,}){
    _carBrand = carBrand;
    _carCondition = carCondition;
    _numberOfSeats = numberOfSeats;
    _plateNumber = plateNumber;
    _carImages = carImages;
}

  set carBrand(String ?value) {
    _carBrand = value;
  }

  EditProfileRequestEntity.fromJson(dynamic json) {
    _carBrand = json['carBrand'];
    _carCondition = json['carCondition'];
    _numberOfSeats = json['numberOfSeats'];
    _plateNumber = json['plateNumber'];
    _carImages = json['carImages'] != null ? json['carImages'].cast<String>() : [];
  }
  String? _carBrand;
  String? _carCondition;
  num? _numberOfSeats;
  String? _plateNumber;
  List<String>? _carImages;
EditProfileRequestEntity copyWith({  String? carBrand,
  String? carCondition,
  num? numberOfSeats,
  String? plateNumber,
  List<String>? carImages,
}) => EditProfileRequestEntity(  carBrand: carBrand ?? _carBrand,
  carCondition: carCondition ?? _carCondition,
  numberOfSeats: numberOfSeats ?? _numberOfSeats,
  plateNumber: plateNumber ?? _plateNumber,
  carImages: carImages ?? _carImages,
);
  String? get carBrand => _carBrand;
  String? get carCondition => _carCondition;
  num? get numberOfSeats => _numberOfSeats;
  String? get plateNumber => _plateNumber;
  List<String>? get carImages => _carImages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['carBrand'] = _carBrand;
    map['carCondition'] = _carCondition;
    map['numberOfSeats'] = _numberOfSeats;
    map['plateNumber'] = _plateNumber;
    map['carImages'] = _carImages;
    return map;
  }

  set carCondition(String ?value) {
    _carCondition = value;
  }

  set numberOfSeats(num ?value) {
    _numberOfSeats = value;
  }

  set plateNumber(String? value) {
    _plateNumber = value;
  }

  set carImages(List<String> ?value) {
    _carImages = value;
  }
}