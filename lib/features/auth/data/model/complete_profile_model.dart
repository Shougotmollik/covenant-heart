import 'dart:io';

class CompleteProfileModel {
  String? userId;
  File? verificationPhoto;
  List<File>? profilePhotos;
  ProfileData? profileData;
  List<QuestionAndAnswer>? questionAndAnswer;

  CompleteProfileModel({
    this.userId,
    this.verificationPhoto,
    this.profilePhotos,
    this.profileData,
    this.questionAndAnswer,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'verification_photo': verificationPhoto,
      'profile_photos': profilePhotos?.map((file) => file).toList(),
      'profile_data': profileData?.toJson(),
      'pre_date_questions_and_answers': questionAndAnswer
          ?.map((qa) => qa.toJson())
          .toList(),
    };
  }

  @override
  String toString() {
    return 'CompleteProfileModel{userId: $userId, verificationPhoto: $verificationPhoto, profilePhotos: $profilePhotos, profileData: $profileData, questionAndAnswer: $questionAndAnswer}';
  }
}

class ProfileData {
  String? bio;
  String? hobbies;
  String? gender;
  int? age;
  String? country;
  String? location;
  int? ageFrom;
  int? ageTo;
  String? smokingChoice;
  String? drinkingChoice;
  String? faithLevel;
  String? faithAndChurch;
  String? relationalIntention;
  String? fashionStyle;
  String? physicalActivity;
  String?ethnicity;
  String? educationLevel;
  String? kids;
  String? futureKids;
  String? feet;
  String? inches;
  String? placeID;
  String? latitude;
  String? longitude;

  ProfileData({
    this.bio,
    this.hobbies,
    this.gender,
    this.age,
    this.country,
    this.location,
    this.ageFrom,
    this.ageTo,
    this.smokingChoice,
    this.drinkingChoice,
    this.faithLevel,
    this.faithAndChurch,
    this.relationalIntention,
    this.fashionStyle,
    this.physicalActivity,
    this.ethnicity,
    this.futureKids,
    this.educationLevel,
    this.kids,
    this.feet,
    this.inches ,
    this.placeID,
    this.latitude,
    this.longitude,

  });

  Map<String, dynamic> toJson() => {
    "bio": bio,
    "hobbies": hobbies,
    "gender": gender,
    "age": age,
    "country": country,
    "location": location,
    "age_from": ageFrom,
    "age_to": ageTo,
    "smoking_choice": smokingChoice,
    "drinking_choice": drinkingChoice,
    "faith_level": faithLevel,
    "faith_and_church": faithAndChurch,
    "relational_intention": relationalIntention,
    "fashion_style": fashionStyle,
    "physical_activity": physicalActivity,
    "ethnitity":    ethnicity,
    "education_level": educationLevel,
    "kids": kids,
    "future_kids": futureKids,
    "feet": feet,
    "inch": inches,
    "place_id": placeID,
    "latitude": latitude,
    "longitude": longitude,
  };

}

class QuestionAndAnswer {
  final String? question;
  final String? answer;

  QuestionAndAnswer({this.question, this.answer});

  Map<String, dynamic> toJson() {
    return {'question': question, 'answer': answer};
  }
}
