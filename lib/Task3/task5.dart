void main() {
  Map students = {
    'Mostafa': 100,
    'Ahmed': 50,
    'Yousef': 40,
    'Taha': 90,
    'Amir': 60,
    'Hany': 10,
    'Mahmoud': 70,
  };

  students.forEach((name, value) {
    print('Student : $name  Grade: $value ');
  });

  Map passedStudents = Map.fromEntries(
    students.entries.where((entry) => entry.value >= 50),
  );
  print(
    "Students who passed (grade 50 or above):\n ${passedStudents.entries.map((e) => '- ${e.key}: ${e.value}').join('\n')}",
  );
  Map failedStudents = Map.fromEntries(
    students.entries.where((entry) => entry.value < 50),
  );
  print(
    "Students who failed:\n ${failedStudents.entries.map((e) => '- ${e.key}: ${e.value}').join('\n')}",
  );

print(
    "Class Average ${students.values.reduce((a, b) => a + b) / students.length}",
  );

  print(
    "Student With Highest Grade ${students.entries.reduce((a, b) => a.value > b.value ? a : b)}",
  );
}
