import 'dart:io';

void main() {
  int num;
  num = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= num; i++) {
    print(i);
  }
}
