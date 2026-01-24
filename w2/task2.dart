void main() {
  final Student student1 = Student('oleg', 10);
  final Student student2 = Student('oleg2', 10);

  print('оценки 1 и 2 студента равны? ${student1 == student2}');
}

class Student {
  final String name;
  final int grade;

  Student(this.name, this.grade);

  bool operator >(Student otherStudent) => this.grade > otherStudent.grade;
  bool operator <(Student otherStudent) => this.grade < otherStudent.grade;
  bool operator ==(covariant Student otherStudent) => this.grade == otherStudent.grade;
}