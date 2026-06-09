class Student {
  final int id;
  final String firstName;
  final String lastName;
  final int grade;

  Student({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.grade,
  });

  void displayStudentInfo() {
    print(
      'İsim-Soyisim: $firstName $lastName, Sınıf: $grade, Öğrenci Numarası: $id',
    );
  }
}
