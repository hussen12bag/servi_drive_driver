class TripRoute {
  TripRoute({
    String? id,
    String? routeName,
    Map<String, dynamic>? routeNameTranslations,
    bool? isActive,
    String? createdAt,
  }) {
    _id = id;
    _routeName = routeName;
    _routeNameTranslations = routeNameTranslations;
    _isActive = isActive;
    _createdAt = createdAt;
  }

  TripRoute.fromJson(Map<String, dynamic> json) {
    _id = json['_id'];
    
    // Handle routeName which can be either String or Map<String, dynamic>
    if (json['routeName'] is Map) {
      _routeNameTranslations = Map<String, dynamic>.from(json['routeName']);
      // Default to English, will be overridden by getLocalizedRouteName
      _routeName = _routeNameTranslations?['en'] ?? _routeNameTranslations?['ar'] ?? '';
    } else if (json['routeName'] is String) {
      _routeName = json['routeName'];
    }
    
    _isActive = json['isActive'];
    _createdAt = json['createdAt'];
  }

  String? _id;
  String? _routeName;
  Map<String, dynamic>? _routeNameTranslations;
  bool? _isActive;
  String? _createdAt;

  String? get id => _id;
  String? get routeName => _routeName;
  Map<String, dynamic>? get routeNameTranslations => _routeNameTranslations;
  bool? get isActive => _isActive;
  String? get createdAt => _createdAt;

  /// Get route name in the specified language
  /// [lang] should be 'en' or 'ar', defaults to 'en'
  String getLocalizedRouteName(String lang) {
    if (_routeNameTranslations != null) {
      return _routeNameTranslations![lang] ?? _routeNameTranslations!['en'] ?? _routeName ?? '';
    }
    return _routeName ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': _id,
      'routeName': _routeNameTranslations ?? _routeName,
      'isActive': _isActive,
      'createdAt': _createdAt,
    };
  }
}
