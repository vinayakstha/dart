import 'package:assignment_1/bank.dart';
import 'package:assignment_1/checking_account.dart';
import 'package:assignment_1/premium_account.dart';
import 'package:assignment_1/savings_account.dart';

void main(){
  Bank bank = Bank();

  var a1 = SavingsAccount(accountNumber: 1, accountHolderName: "Vinayak", balance: 500);
  var a2 = CheckingAccount(accountNumber: 2, accountHolderName: "Ram", balance: 600);
  var a3 = PremiumAccount(accountNumber: 3, accountHolderName: "Shyam", balance: 700);

  bank.createAccount(a1);
  bank.createAccount(a2);
  bank.createAccount(a3);

  bank.showAllAccounts();

  bank.transaction(senderAccountNumber: 1, receiverAccountNumber: 3, amount: 100);
  bank.showAllAccounts();
}