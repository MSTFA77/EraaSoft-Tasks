import 'dart:io';

import 'bank_account.dart';

void main() {
  stdout.write("Enter The Account Holder Name : ");
  String name = stdin.readLineSync() ?? "";
  stdout.write("Enter The Account Holder Address : ");
  String accountNumber = stdin.readLineSync() ?? "";
  BankAccount eraaSoftBank = BankAccount(name, accountNumber, Role.admin);
  eraaSoftBank.getAccountData(Role.accountHolder);
    while (true) {
      eraaSoftBank.set(Role.accountHolder);
    }
  }
