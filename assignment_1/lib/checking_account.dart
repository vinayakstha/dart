import 'package:assignment_1/bank_account.dart';

class CheckingAccount extends BankAccount{

  CheckingAccount({required super.accountNumber, required super.accountHolderName, required super.balance});

  @override
  bool deposit(double amount) {
    setBalance = getBalance + amount;
    print("Deposit successful. \$$amount added to your account.");
    print("Your new balance is \$$getBalance");
    return true;
  }

  @override
  bool withdraw(double amount) {
    double newBalance = getBalance - amount;
    if(newBalance < 0){
      newBalance -= 35;
      setBalance = newBalance;
      print("WARNING: Overdraft detected. A \$35 fee has been applied.");
      print("Transaction processed. Your new balance is \$$newBalance.");
      return true;
    }else{
      setBalance = newBalance;
      print("Transaction successful. You have \$$getBalance left in your account");
      return true;
    }
  }
}
