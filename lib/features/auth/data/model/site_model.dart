// To parse this JSON data, do
//
//     final siteResponse = siteResponseFromJson(jsonString);

import 'dart:convert';

SiteResponse siteResponseFromJson(String str) => SiteResponse.fromJson(json.decode(str));

String siteResponseToJson(SiteResponse data) => json.encode(data.toJson());

class SiteResponse {
  String termsAndConditions;
  String privacyPolicy;
  String communityGuideline;

  SiteResponse({
    required this.termsAndConditions,
    required this.privacyPolicy,
    required this.communityGuideline,
  });

  factory SiteResponse.fromJson(Map<String, dynamic> json) => SiteResponse(
    termsAndConditions: json["terms_and_conditions"],
    privacyPolicy: json["privacy_policy"],
    communityGuideline: json["community_guideline"],
  );

  Map<String, dynamic> toJson() => {
    "terms_and_conditions": termsAndConditions,
    "privacy_policy": privacyPolicy,
    "community_guideline": communityGuideline,
  };
}
