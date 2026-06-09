import 'lecture.dart';
import 'student.dart';

class Grade {
  final int gradeId;
  final int grade;
  final Lecture lecture;
  final Student student;

  Grade({required this.gradeId, required this.grade, required this.lecture, required this.student});

  void displayGradeInfo() {
    print(
      '${student.firstName} ${student.lastName} adlı öğrenci $lecture.name adlı dersten $grade puan aldı.',
    );
  }
}
