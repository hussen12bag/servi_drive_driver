import 'dart:convert';

/// Make Offer Request Entity
/// 
/// Request structure:
/// {
///   "tripId": "507f1f77bcf86cd799439011",
///   "proposedPrice": 150.5,
///   "description": "I can pick you up 15 minutes early if needed"
/// }

MakeOfferRequestEntity makeOfferRequestEntityFromJson(String str) => MakeOfferRequestEntity.fromJson(json.decode(str));
String makeOfferRequestEntityToJson(MakeOfferRequestEntity data) => json.encode(data.toJson());

class MakeOfferRequestEntity {
  MakeOfferRequestEntity({
    String? tripId,
    double? proposedPrice,
    String? description,
  }) {
    _tripId = tripId;
    _proposedPrice = proposedPrice;
    _description = description;
  }

  MakeOfferRequestEntity.fromJson(dynamic json) {
    _tripId = json['tripId'];
    _proposedPrice = json['proposedPrice']?.toDouble();
    _description = json['description'];
  }

  String? _tripId;
  double? _proposedPrice;
  String? _description;

  MakeOfferRequestEntity copyWith({
    String? tripId,
    double? proposedPrice,
    String? description,
  }) => MakeOfferRequestEntity(
    tripId: tripId ?? _tripId,
    proposedPrice: proposedPrice ?? _proposedPrice,
    description: description ?? _description,
  );

  String? get tripId => _tripId;
  double? get proposedPrice => _proposedPrice;
  String? get description => _description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tripId'] = _tripId;
    map['proposedPrice'] = _proposedPrice;
    map['description'] = _description;
    return map;
  }
}
