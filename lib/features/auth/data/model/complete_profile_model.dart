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
  double? height;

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
    this.height,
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
    "height": height,
  };

  @override
  String toString() {
    return 'ProfileData{bio: $bio, hobbies: $hobbies, gender: $gender, age: $age, country: $country, location: $location, ageFrom: $ageFrom, ageTo: $ageTo, smokingChoice: $smokingChoice, drinkingChoice: $drinkingChoice, faithLevel: $faithLevel, faithAndChurch: $faithAndChurch, relationalIntention: $relationalIntention, fashionStyle: $fashionStyle, physicalActivity: $physicalActivity, height: $height}';
  }
}

class QuestionAndAnswer {
  final String? question;
  final String? answer;

  QuestionAndAnswer({this.question, this.answer});

  Map<String, dynamic> toJson() {
    return {'question': question, 'answer': answer};
  }

  @override
  String toString() {
    return 'QuestionAndAnswer{question: $question, answer: $answer}';
  }
}
