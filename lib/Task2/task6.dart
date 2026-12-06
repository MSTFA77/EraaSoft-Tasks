import 'dart:io';

void main() {
  print("Enter the size of your list : ");
  int size = int.parse(stdin.readLineSync()!);
  print("Enter your Target number list : ");
  int target = int.parse(stdin.readLineSync()!);
  List<int> numbers = [];
  int count = 0;
  int locationOfTarget = 0;
  for (int i = 0; i <= size; i++) {
    print("Enter The Elements Of the List");
    int number = int.parse(stdin.readLineSync()!);
    numbers.add(number);
    if (count == 0 && target == number) {
      locationOfTarget = i += 1;
      count++;
      continue;
    }
    if (target == number) {
      count++;
    }
  }
  print(
    count == 0
        ? 'Target number ($target) is not found in the list.'
        : 'Target number ($target) was found in list : $numbers on elemnt number $locationOfTarget and repeated $count times.',
  );
}
