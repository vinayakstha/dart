import 'package:assignment_1/bank_account.dart';

class CheckingAccount extends BankAccount{

  CheckingAccount(super._accountNumber, super._accountHolderName, super._balance);

  @override
  void deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is $getBalance");
  }

  @override
  void withdraw(double amount) {
    setBalance = getBalance - amount;
    if(getBalance < 0){
      setBalance = getBalance - 35;
    }
    print("Transaction successful. You have \$$getBalance left in your account");
  }
}