import 'package:assignment_1/bank.dart';
import 'package:assignment_1/checking_account.dart';
import 'package:assignment_1/premium_account.dart';
import 'package:assignment_1/savings_account.dart';
import 'package:assignment_1/student_account.dart';

void main(){
  Bank bank = Bank();

  var a1 = SavingsAccount(accountNumber: 1, accountHolderName: "Vinayak", balance: 10000);
  var a2 = CheckingAccount(accountNumber: 2, accountHolderName: "Ram", balance: 6000);
  var a3 = PremiumAccount(accountNumber: 3, accountHolderName: "Shyam", balance: 15000);
  var a4 = StudentAccount(accountNumber: 4, accountHolderName: "Shrestha", balance: 4000);
  bank.createAccount(a1);
  bank.createAccount(a2);
  bank.createAccount(a3);
  bank.createAccount(a4);

  bank.showAllAccounts();

  bank.transaction(senderAccountNumber: 1, receiverAccountNumber: 2, amount: 100);
  bank.transaction(senderAccountNumber: 1, receiverAccountNumber: 3, amount: 100);
  bank.transaction(senderAccountNumber: 1, receiverAccountNumber: 4, amount: 200);

  print(a4.displayTransactionHistory());
  bank.showAllAccounts();
}