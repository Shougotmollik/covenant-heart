class UserProfileDto {
  String? country;
  String? gender;
  String? kids;
  String? bio;
  String? ethnicity;
  String? hobbies;
  String? educationLevel;
  int? age;
  int? feet;
  int? inch;
  String? location;
  String? smokingChoice;
  String? drinkingChoice;
  String? faithLevel;
  String? faithAndChurch;
  String? relationalIntention;
  String? fashionStyle;
  String? physicalActivity;
  int? ageFrom;
  int? ageTo;
  String? placeId;
  String? latitude;
  String? longitude;
  String? name;
  String? futureKids;

  UserProfileDto({
    this.country,
    this.gender,
    this.kids,
    this.bio,
    this.ethnicity,
    this.hobbies,
    this.educationLevel,
    this.age,
    this.feet,
    this.inch,
    this.location,
    this.smokingChoice,
    this.drinkingChoice,
    this.faithLevel,
    this.faithAndChurch,
    this.relationalIntention,
    this.fashionStyle,
    this.physicalActivity,
    this.ageFrom,
    this.ageTo,
    this.placeId,
    this.latitude,
    this.longitude,
    this.name,
    this.futureKids,

  });

  factory UserProfileDto.fromJson(Map<String, dynamic> json) {
    return UserProfileDto(
      country: json['country'],
      gender: json['gender'],
      kids: json['kids'],
      bio: json['bio'],
      ethnicity: json['ethnitity'],
      hobbies: json['hobbies'],
      educationLevel: json['education_level'],
      age: json['age'],
      feet: json['feet'],
      inch: json['inch'],
      location: json['location'],
      smokingChoice: json['smoking_choice'],
      drinkingChoice: json['drinking_choice'],
      faithLevel: json['faith_level'],
      faithAndChurch: json['faith_and_church'],
      relationalIntention: json['relational_intention'],
      fashionStyle: json['fashion_style'],
      physicalActivity: json['physical_activity'],
      ageFrom: json['age_from'],
      ageTo: json['age_to'],
      placeId: json['place_id'],
      latitude: json['latitude'] ,
      longitude: json['longitude'],
      name:  json['full_name'] ,
      futureKids:  json['future_kids'] ,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'gender': gender,
      'kids': kids,
      'bio': bio,
      'ethnitity': ethnicity,
      'hobbies': hobbies,
      'education_level': educationLevel,
      'age': age,
      'feet': feet,
      'inch': inch,
      'location': location,
      'smoking_choice': smokingChoice,
      'drinking_choice': drinkingChoice,
      'faith_level': faithLevel,
      'faith_and_church': faithAndChurch,
      'relational_intention': relationalIntention,
      'fashion_style': fashionStyle,
      'physical_activity': physicalActivity,
      'age_from': ageFrom,
      'age_to': ageTo,
      'place_id': placeId,
      'latitude': latitude,
      'longitude': longitude,
      'full_name': name,
      'future_kids': futureKids,
    };
  }
}
