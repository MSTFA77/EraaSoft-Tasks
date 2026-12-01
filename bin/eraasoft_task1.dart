import 'dart:io';

import 'package:eraasoft_task1/task1.dart' as task1;
import 'package:eraasoft_task1/task2.dart' as task2;
import 'package:eraasoft_task1/task3.dart' as task3;
import 'package:eraasoft_task1/task4.dart' as task4;
import 'package:eraasoft_task1/task5.dart' as task5;

void main() {
  while (true) {
    print('''
========== Select any Task (Just Enter Number of Task ) ==========
1- Task1 (About Me)
2- Task2 (Favorite Things)
3- Task3 (Shopping Receipt)
4- Task4 (Student Grades)
5- Task5 (Movie Information)

or 

Q for Exit the Program 
===================================
''');

    String? choice = stdin.readLineSync()?.trim();

    if (choice?.toLowerCase() == 'q') {
      print('Exiting program... Goodbye!');
      break;
    }

    int? task = int.tryParse(choice ?? '');

    switch (task) {
      case 1:
        task1.AboutMe person = task1.AboutMe();
        person.setInformation();
        person.printInfo();
        break;
      case 2:
        task2.Data data = task2.Data();
        task2.FavoriteThings favorites = task2.FavoriteThings.fromMap(data.myData);
        favorites.printFavorites();
        break;
      case 3:
        task3.ViewTotal view = task3.ViewTotal();
        view.printTotal();
        break;
      case 4:
        task4.StudentData studentData = task4.StudentData();
        task4.Graderesults graderesults = task4.Graderesults(studentData.students);
        task4.StudentViewResults studentViewResults = task4.StudentViewResults();
        studentViewResults.display(graderesults.getStudentResults());
        break;
      case 5:
    task5.Movies movies = task5.Movies();
    task5.MovieManager movieManager = task5.MovieManager(movies);
    movieManager.searchMovie('Interstellar');
        break;
      default:
        print('Invalid choice! Please enter a number from 1 to 5, or Q to exit.');
    }
  }
}
