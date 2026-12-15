/// Response models for the Word Opposites API.

/// API Response wrapper.
class WordoppositeResponse {
  final String status;
  final dynamic error;
  final WordoppositeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordoppositeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordoppositeResponse.fromJson(Map<String, dynamic> json) => WordoppositeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordoppositeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Word Opposites API.

class WordoppositeData {
  String? word;
  List<String>? opposites;
  List<WordoppositeDataSensesItem>? senses;

  WordoppositeData({
    this.word,
    this.opposites,
    this.senses,
  });

  factory WordoppositeData.fromJson(Map<String, dynamic> json) => WordoppositeData(
      word: json['word'],
      opposites: (json['opposites'] as List?)?.cast<String>(),
      senses: (json['senses'] as List?)?.map((e) => WordoppositeDataSensesItem.fromJson(e)).toList(),
    );
}

class WordoppositeDataSensesItem {
  String? partOfSpeech;
  List<String>? opposites;

  WordoppositeDataSensesItem({
    this.partOfSpeech,
    this.opposites,
  });

  factory WordoppositeDataSensesItem.fromJson(Map<String, dynamic> json) => WordoppositeDataSensesItem(
      partOfSpeech: json['partOfSpeech'],
      opposites: (json['opposites'] as List?)?.cast<String>(),
    );
}

class WordoppositeRequest {
  String word;

  WordoppositeRequest({
    required this.word,
  });

  Map<String, dynamic> toJson() => {
      'word': word,
    };
}
