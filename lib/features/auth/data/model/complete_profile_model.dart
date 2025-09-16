import 'dart:io';

class CompleteProfileModel {
  String userId;
  File verificationPhoto;
  List<File> profilePhotos;
  ProfileData profileData;
  List<QuestionAndAnswer> questionAndAnswer;

  CompleteProfileModel({
    required this.userId,
    required this.verificationPhoto,
    required this.profilePhotos,
    required this.profileData,
    required this.questionAndAnswer,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'verification_photo': verificationPhoto,
      'profile_photos': profilePhotos.map((file) => file).toList(),
      'profile_data': profileData.toJson(),
      'question_and_answer': questionAndAnswer
          .map((qa) => qa.toJson())
          .toList(),
    };
  }
}

class ProfileData {
  String bio;//done
  String hobbies;//done
  String gender;//done
  int age;//done
  String country; //done
  String location;//done
  int ageFrom;//done
  int ageTo;//done
  String smokingChoice;//done
  String drinkingChoice;//done
  String faithLevel;//done
  String faithAndChurch;//done
  String relationalIntention;//done
  String fashionStyle;//done
  String physicalActivity;//done
  double height;//done

  ProfileData({
    required this.bio,
    required this.hobbies,
    required this.gender,
    required this.age,
    required this.country,
    required this.location,
    required this.ageFrom,
    required this.ageTo,
    required this.smokingChoice,
    required this.drinkingChoice,
    required this.faithLevel,
    required this.faithAndChurch,
    required this.relationalIntention,
    required this.fashionStyle,
    required this.physicalActivity,
    required this.height,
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
}

class QuestionAndAnswer {
  final int question;
  final String answer;

  QuestionAndAnswer({required this.question, required this.answer});

  Map<String, dynamic> toJson() {
    return {'question': question, 'answer': answer};
  }
}
