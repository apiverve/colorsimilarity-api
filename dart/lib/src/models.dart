/// Response models for the Color Similarity Calculator API.

/// API Response wrapper.
class ColorsimilarityResponse {
  final String status;
  final dynamic error;
  final ColorsimilarityData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ColorsimilarityResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ColorsimilarityResponse.fromJson(Map<String, dynamic> json) => ColorsimilarityResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ColorsimilarityData.fromJson(json['data']) : null,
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

/// Response data for the Color Similarity Calculator API.

class ColorsimilarityData {
  ColorsimilarityDataColor1? color1;
  ColorsimilarityDataColor2? color2;
  num? rgbDistance;
  num? rgbSimilarity;
  num? hslSimilarity;
  num? overallSimilarity;
  num? deltaE;
  num? deltaE_2000;
  num? hueDifference;
  num? saturationDifference;
  num? lightnessDifference;
  String? similarityCategory;
  String? perceptualCategory;
  bool? areIdentical;

  ColorsimilarityData({
    this.color1,
    this.color2,
    this.rgbDistance,
    this.rgbSimilarity,
    this.hslSimilarity,
    this.overallSimilarity,
    this.deltaE,
    this.deltaE_2000,
    this.hueDifference,
    this.saturationDifference,
    this.lightnessDifference,
    this.similarityCategory,
    this.perceptualCategory,
    this.areIdentical,
  });

  factory ColorsimilarityData.fromJson(Map<String, dynamic> json) => ColorsimilarityData(
      color1: json['color1'] != null ? ColorsimilarityDataColor1.fromJson(json['color1']) : null,
      color2: json['color2'] != null ? ColorsimilarityDataColor2.fromJson(json['color2']) : null,
      rgbDistance: json['rgb_distance'],
      rgbSimilarity: json['rgb_similarity'],
      hslSimilarity: json['hsl_similarity'],
      overallSimilarity: json['overall_similarity'],
      deltaE: json['delta_e'],
      deltaE_2000: json['delta_e_2000'],
      hueDifference: json['hue_difference'],
      saturationDifference: json['saturation_difference'],
      lightnessDifference: json['lightness_difference'],
      similarityCategory: json['similarity_category'],
      perceptualCategory: json['perceptual_category'],
      areIdentical: json['are_identical'],
    );
}

class ColorsimilarityDataColor1 {
  String? hex;
  ColorsimilarityDataColor1Rgb? rgb;
  ColorsimilarityDataColor1Hsl? hsl;

  ColorsimilarityDataColor1({
    this.hex,
    this.rgb,
    this.hsl,
  });

  factory ColorsimilarityDataColor1.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor1(
      hex: json['hex'],
      rgb: json['rgb'] != null ? ColorsimilarityDataColor1Rgb.fromJson(json['rgb']) : null,
      hsl: json['hsl'] != null ? ColorsimilarityDataColor1Hsl.fromJson(json['hsl']) : null,
    );
}

class ColorsimilarityDataColor1Rgb {
  num? r;
  num? g;
  num? b;

  ColorsimilarityDataColor1Rgb({
    this.r,
    this.g,
    this.b,
  });

  factory ColorsimilarityDataColor1Rgb.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor1Rgb(
      r: json['r'],
      g: json['g'],
      b: json['b'],
    );
}

class ColorsimilarityDataColor1Hsl {
  num? h;
  num? s;
  num? l;

  ColorsimilarityDataColor1Hsl({
    this.h,
    this.s,
    this.l,
  });

  factory ColorsimilarityDataColor1Hsl.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor1Hsl(
      h: json['h'],
      s: json['s'],
      l: json['l'],
    );
}

class ColorsimilarityDataColor2 {
  String? hex;
  ColorsimilarityDataColor2Rgb? rgb;
  ColorsimilarityDataColor2Hsl? hsl;

  ColorsimilarityDataColor2({
    this.hex,
    this.rgb,
    this.hsl,
  });

  factory ColorsimilarityDataColor2.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor2(
      hex: json['hex'],
      rgb: json['rgb'] != null ? ColorsimilarityDataColor2Rgb.fromJson(json['rgb']) : null,
      hsl: json['hsl'] != null ? ColorsimilarityDataColor2Hsl.fromJson(json['hsl']) : null,
    );
}

class ColorsimilarityDataColor2Rgb {
  num? r;
  num? g;
  num? b;

  ColorsimilarityDataColor2Rgb({
    this.r,
    this.g,
    this.b,
  });

  factory ColorsimilarityDataColor2Rgb.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor2Rgb(
      r: json['r'],
      g: json['g'],
      b: json['b'],
    );
}

class ColorsimilarityDataColor2Hsl {
  num? h;
  num? s;
  num? l;

  ColorsimilarityDataColor2Hsl({
    this.h,
    this.s,
    this.l,
  });

  factory ColorsimilarityDataColor2Hsl.fromJson(Map<String, dynamic> json) => ColorsimilarityDataColor2Hsl(
      h: json['h'],
      s: json['s'],
      l: json['l'],
    );
}

class ColorsimilarityRequest {
  String color1;
  String color2;

  ColorsimilarityRequest({
    required this.color1,
    required this.color2,
  });

  Map<String, dynamic> toJson() => {
      'color1': color1,
      'color2': color2,
    };
}
