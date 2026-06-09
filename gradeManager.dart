import 'grade.dart';

class GradeManager {
  final List<Grade> gradeList = [];

  Future<void> addGrade(Grade grade) async {
    await Future.delayed(const Duration(seconds: 1));
    gradeList.add(grade);
    print(
      '$grade.student.firstName ${grade.student.lastName} \'in ${grade.lecture.lectureName} notu eklendi',
    );
  }

  void removeGrade(int id) {
    if (gradeList.isEmpty) {
      print('Bu liste boş!');
      return;
    }

    int previousSize = gradeList.length;

    gradeList.removeWhere((grade) => grade.gradeId == id);

    if (previousSize != gradeList.length) {
      print('$id\'li not silindi!');
    } else {
      print('$id\'li not silinemedi!');
    }
  }

  void showStudentGrades(int studentId) {
    var studentGrades = gradeList.where(
      (grade) => grade.student.id == studentId,
    );
    if (studentGrades.isEmpty) {
      print('$studentId numaralı öğrenciye dair herhangi bir not girilmemiş.');
      return;
    }
    for (var grade in studentGrades) {
      grade.displayGradeInfo();
    }
  }

  double calculateAveragePoints(int studentId) {
    var studentGrades = gradeList.where(
      (grade) => grade.student.id == studentId,
    );

    if (studentGrades.isEmpty) {
      return 0.0;
    }

    int total = 0;
    for (var grade in studentGrades) {
      total += grade.grade;
    }
    return total / studentGrades.length;
  }

  void displayAverageGrades(int studentId) {
    double averageGrade = calculateAveragePoints(studentId);
    print(
      '$studentId öğrenci numaralı öğrencinin not ortalaması: $averageGrade',
    );
  }
}
