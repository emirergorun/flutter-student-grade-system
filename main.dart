import 'grade.dart';
import 'gradeManager.dart';
import 'lecture.dart';
import 'student.dart';

void main() async {
  print('=== DETAYLI ÖĞRENCİ YÖNETİM SİSTEMİ STRES TESTİ ===\n');

  GradeManager manager = GradeManager();

  // 1. 10 Adet Öğrenci Tanımlaması
  Student ogrenci1 = Student(id: 401, firstName: 'Ali', lastName: 'Akgün', grade: 4);
  Student ogrenci2 = Student(id: 402, firstName: 'Kerem', lastName: 'Sönmez', grade: 1);
  Student ogrenci3 = Student(id: 403, firstName: 'Zeynep', lastName: 'Yılmaz', grade: 3);
  Student ogrenci4 = Student(id: 404, firstName: 'Ahmet', lastName: 'Kaya', grade: 2);
  Student ogrenci5 = Student(id: 405, firstName: 'Ayşe', lastName: 'Demir', grade: 4);
  Student ogrenci6 = Student(id: 406, firstName: 'Can', lastName: 'Çelik', grade: 1);
  Student ogrenci7 = Student(id: 407, firstName: 'Elif', lastName: 'Şahin', grade: 3);
  Student ogrenci8 = Student(id: 408, firstName: 'Burak', lastName: 'Yıldız', grade: 2);
  Student ogrenci9 = Student(id: 409, firstName: 'Deniz', lastName: 'Özcan', grade: 4);
  Student ogrenci10 = Student(id: 410, firstName: 'Mert', lastName: 'Arslan', grade: 2);

  // 2. 5 Adet Ders (Lecture) Tanımlaması
  Lecture mobilDev = Lecture(lectureName: 'Mobil Programlama (Flutter)');
  Lecture aiCourse = Lecture(lectureName: 'Yapay Zeka (YOLO & Q-Learning)');
  Lecture dataAnalysis = Lecture(lectureName: 'Veri Analizi');
  Lecture backendDev = Lecture(lectureName: 'Backend Geliştirme (Java/Spring)');
  Lecture germanCourse = Lecture(lectureName: 'Almanca 1');

  // 3. Toplu Not Havuzu Oluşturma
  // Testi zorlaştırmak için bazı öğrencilere çok not, bazılarına tek not giriyoruz.
  List<Grade> topluNotlar = [
    // Emir'in Notları
    Grade(gradeId: 1001, grade: 95, lecture: mobilDev, student: ogrenci1),
    Grade(gradeId: 1002, grade: 88, lecture: backendDev, student: ogrenci1),
    Grade(gradeId: 1003, grade: 92, lecture: aiCourse, student: ogrenci1),
    Grade(gradeId: 1004, grade: 85, lecture: dataAnalysis, student: ogrenci1),
    
    // Kerem'in Notları
    Grade(gradeId: 1005, grade: 75, lecture: germanCourse, student: ogrenci2),
    Grade(gradeId: 1006, grade: 60, lecture: dataAnalysis, student: ogrenci2),
    
    // Diğer Öğrencilerin Karışık Notları
    Grade(gradeId: 1007, grade: 100, lecture: mobilDev, student: ogrenci3),
    Grade(gradeId: 1008, grade: 45, lecture: backendDev, student: ogrenci4),
    Grade(gradeId: 1009, grade: 80, lecture: aiCourse, student: ogrenci5),
    Grade(gradeId: 1010, grade: 55, lecture: germanCourse, student: ogrenci6),
    Grade(gradeId: 1011, grade: 90, lecture: dataAnalysis, student: ogrenci7),
    Grade(gradeId: 1012, grade: 70, lecture: mobilDev, student: ogrenci8),
    Grade(gradeId: 1013, grade: 85, lecture: backendDev, student: ogrenci9),
    Grade(gradeId: 1014, grade: 65, lecture: aiCourse, student: ogrenci10),
  ];

  print('--- 1. ASENKRON NOT GİRİŞİ BAŞLIYOR ---');
  print('Not: 14 adet not giriliyor, her biri 1 saniye gecikmeli olduğu için bu işlem yaklaşık 14 saniye sürecektir...\n');
  
  // Döngü ile listeyi tarayıp asenkron olarak teker teker ekliyoruz
  for (var grade in topluNotlar) {
    await manager.addGrade(grade);
  }
  print('\n[SİSTEM] Tüm not girişleri başarıyla tamamlandı!\n');

  print('--- 2. FİLTRELEME VE LİSTELEME TESTLERİ ---');
  print('>> Emir Ergörün (401) Karnesi:');
  manager.showStudentGrades(401);

  print('\n>> Kerem Ergörün (402) Karnesi:');
  manager.showStudentGrades(402);

  print('\n>> Mert Arslan (410) Karnesi:');
  manager.showStudentGrades(410);

  print('\n--- 3. ORTALAMA HESAPLAMA TESTLERİ ---');
  manager.displayAverageGrades(401); // 4 notu var, doğru bölecek mi?
  manager.displayAverageGrades(402); // 2 notu var
  manager.displayAverageGrades(410); // 1 notu var

  print('\n--- 4. ERKEN ÇIKIŞ (GUARD CLAUSE) TESTİ ---');
  // Sisteme kayıtlı ama hiç not girilmemiş bir öğrenci (Örn: 9999 ID'li hayali biri)
  manager.showStudentGrades(9999);
  manager.displayAverageGrades(9999); // Ortalama hesabı da 0.0 veya hata vermeden dönmeli

  print('\n--- 5. SİLME VE GÜNCELLEME TESTLERİ ---');
  print('>> Emir\'in Veri Analizi notunu (ID: 1004) siliyoruz:');
  manager.removeGrade(1004);

  print('\n>> Olmayan bir notu (ID: 5555) silmeyi deniyoruz:');
  manager.removeGrade(5555);

  print('\n>> Silme işleminden sonra Emir (401) Güncel Karnesi ve Ortalaması:');
  manager.showStudentGrades(401);
  manager.displayAverageGrades(401);

  print('\n=== STRES TESTİ BAŞARIYLA TAMAMLANDI ===');
}