import 'dart:io';

void main() {
  print("Enter the size of your list : ");
  int size = int.parse(stdin.readLineSync()!);
  List<int> numbers = [];
  List<int> newPositiveList = [];
  int number;
  for (int i = 0; i < size; i++) {
    print("Enter The Elements Of the List");
    number = int.parse(stdin.readLineSync()!);
    numbers.add(number);
    if (number > 0) {
      newPositiveList.add(number);
    }
  }
  print("Your Numbers is : $numbers");
  print("the Positive number is :$newPositiveList ");
}
