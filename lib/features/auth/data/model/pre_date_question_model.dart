class QuestionModel {
  final int id;
  final String question;
  final int ordering;

  QuestionModel({
    required this.id,
    required this.question,
    required this.ordering,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      question: json['question'],
      ordering: json['ordering'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'ordering': ordering,
    };
  }

  static final List<QuestionModel> questions = [
    QuestionModel(
      id: 1,
      question: "What scriptures have been most meaningful in your life ?",
      ordering: 1,
    ),
    QuestionModel(
      id: 2,
      question: "What values are important to you in relationship ?",
      ordering: 2,
    ),
    QuestionModel(
      id: 3,
      question: "What are you looking for in your future spouse ?",
      ordering: 3,
    ),
    QuestionModel(
      id: 4,
      question: "How do you envision your role in Christ Centred Marriage ?",
      ordering: 4,
    ),
  ];

}


