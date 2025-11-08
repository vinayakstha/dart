import 'package:assignment_1/bank_account.dart';

class Bank {
  List<BankAccount> _accounts = [];
  
  void createAccount(BankAccount account){
    _accounts.add(account);
    print("Account created for ${account.getAccountHolderName}");
  }

  BankAccount? findAccountByNumber(int accountNumber){
    for(BankAccount account in _accounts){
      if(accountNumber == account.getAccountNumber){
        return account;
      }
    }
    print("Account not found");
    return null;
  }

  void transaction({
    required int senderAccountNumber,
    required int receiverAccountNumber,
    required double amount}){
  
    BankAccount? senderAccount = findAccountByNumber(senderAccountNumber);
    BankAccount? receiverAccount = findAccountByNumber(receiverAccountNumber);

    if(senderAccount == null || receiverAccount == null){
      print("Transaction failed. Account not found");
    }else{
      bool withdrawSuccess = senderAccount.withdraw(amount);
      if(withdrawSuccess){
        senderAccount.withdraw(amount);
        receiverAccount.deposit(amount);
        print("Transfered \$$amount form $senderAccountNumber to $receiverAccountNumber");
      }else {
        print("Transaction failed. $senderAccountNumber does not meet the minimum balance requirement.");
    }
    }
  }

  void showAllAccounts(){
    for(BankAccount account in _accounts){
      print(account.displayAccountInfo());
    }
  }
}
