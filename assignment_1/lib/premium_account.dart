import 'package:assignment_1/bank_account.dart';
import 'package:assignment_1/interest_bearing.dart';

class PremiumAccount extends BankAccount implements InterestBearing{

  PremiumAccount({required super.accountNumber, required super.accountHolderName, required super.balance});

  @override
  bool deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is $getBalance");
    return true;
  }

  @override
  bool withdraw(double amount) {
    double newBalance = getBalance - amount;
    if(newBalance >= 10000){
      setBalance = newBalance;
      print("Transaction successful. You have \$$getBalance left in your account");
      return true;
    }else{
      print("Transaction failed. Minimum balance of \$10,000 must be maintained.");
      return false;
    }
  }
  
  @override
  double calculateInterest() {
    return getBalance * 0.05;
  }

  @override
  void applyInterest(){
    setBalance = getBalance + calculateInterest();
  }
}