import 'dart:io';

void main() {
  print("Enter the size of your list : ");
  int size = int.parse(stdin.readLineSync()!);
  List<int> numbers = [];
  int max = 0;
  int number;
  for (int i=0;i<size;i++) {
    print("Enter The Elements Of the List");
    number = int.parse(stdin.readLineSync()!);
          numbers.add(number);
    if (number > max) {
      max = number;
    }
  
  }
  print("Your Number is : $numbers");
  print("the max number is :$max ");
}
