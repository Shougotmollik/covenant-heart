class Person {
  final int id;
  final String name;
  final int age;
  final List<String> images;
  bool showing;
  String address;
  String faithLevel;
  List<String> interest;

  Person({
    required this.id,
    required this.name,
    required this.age,
    required this.images,
    this.showing = true,
    required this.address,
    required this.faithLevel,
    required this.interest,
  });
}
