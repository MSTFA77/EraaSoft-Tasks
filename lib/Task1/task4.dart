class StudentData {
  List<Map> students = [
    {
      'name': 'Mostafa',
      'grades': {
        'Math': 90,
        'English': 85,
        'Programming': 95,
      },
      'attendance': true,
    },
    {
      'name': 'Ahmed',
      'grades': {
        'Math': 70,
        'English': 80,
        'Programming': 75,
      },
      'attendance': false,
    },
    {
      'name': 'Omar',
      'grades': {
        'Math': 60,
        'English': 65,
        'Programming': 90,
      },
      'attendance': true,
    },
  ];
}

class Graderesults{
   List<Map> students;
  Graderesults (this.students);
  List<Map> getStudentResults() {
    return students.map((student) {
    final grades = student['grades'] as Map<String, int>;
      final average =
          grades.values.reduce((a, b) => a + b) / grades.length;

      return {
        'name': student['name'],
        'average': average,
      };
    }).toList();
  }


}

class StudentViewResults {
  void display(List <Map> students) {
    for (var student in students) {
      print('\nStudent: ${student['name']}');

      print('Average: ${student['average'].toStringAsFixed(2)}');

    }
  }
}
void main(){
        StudentData studentData = StudentData();
        Graderesults graderesults = Graderesults(studentData.students);
        StudentViewResults studentViewResults = StudentViewResults();
        studentViewResults.display(graderesults.getStudentResults());

}

