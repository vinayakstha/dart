import 'package:assignment_1/bank_account.dart';

class PremiumAccount extends BankAccount implements InterestBearing{

  PremiumAccount(super._accountNumber, super._accountHolderName, super._balance);

  @override
  void deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is $getBalance");
  }

  @override
  void withdraw(double amount) {
    setBalance = getBalance - amount;
    if(getBalance >= 10000){
      print("Transaction successful. You have \$$getBalance left in your account");
    }else{
      print("Transaction failed. Minimum balance of \$10,000 must be maintained.");
    }
  }
  
  @override
  double calculateInterest() {
    return getBalance * 0.05;
  }
}