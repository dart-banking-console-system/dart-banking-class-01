import 'dart:io';
import 'bank_account.dart';
import 'deposit_service.dart';

void main() {
  BankAccount? account;

  while (true) {
    print('\n=== Banking Console System ===');
    print('1. Create Bank Account');
    print('2. Deposit');
    print('3. Withdraw');
    print('4. Check Balance');
    print('5. Transaction History');
    print('6. Exit');
    stdout.write('Choose (1-6): ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Account Number: ');
        String accountNumber = stdin.readLineSync() ?? '';

        stdout.write('Account Holder: ');
        String accountHolder = stdin.readLineSync() ?? '';

        stdout.write('Initial Balance: ');
        double? balance = double.tryParse(stdin.readLineSync() ?? '');

        if (balance == null || balance <= 0) {
          print('Initial balance must be greater than 0.');
        } else {
          account = BankAccount(accountNumber, accountHolder, balance);
          print('Account created for ${account.accountHolder} (\$${account.balance}).');
        }

      case '2':
        if (account == null) {
          print('Please create an account first.');
        } else {
          stdout.write('Deposit Amount: ');
          double? amount = double.tryParse(stdin.readLineSync() ?? '');

          if (amount == null || amount <= 0) {
            print('Deposit amount must be greater than 0.');
          } else {
            deposit(account, amount);
            print('Deposited \$${amount}. New balance: \$${account.balance}.');
          }
        }

      case '3':
        if (account == null) {
          print('Please create an account first.');
        } else {
          // TODO: Student 3 - Withdraw
          print('Withdraw feature coming soon.');
        }

      case '4':
        if (account == null) {
          print('Please create an account first.');
        } else {
          // TODO: Student 4 - Check Balance
          print('Check Balance feature coming soon.');
        }

      case '5':
        if (account == null) {
          print('Please create an account first.');
        } else {
          // TODO: Student 5 - Transaction History
          print('Transaction History feature coming soon.');
        }

      case '6':
        print('Goodbye!');
        return;

      default:
        print('Invalid choice. Please enter 1 to 6.');
    }
  }
}