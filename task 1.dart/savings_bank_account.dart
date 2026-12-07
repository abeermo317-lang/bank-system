import 'bank_account.dart';
import 'client.dart';

class SavingsBankAccount extends BankAccount {
  double _minimumBalance;

  SavingsBankAccount(
    int accountID,
    double initialBalance, {
    double minimumBalance = 1000.0,
    Client? owner,
  })  : _minimumBalance = minimumBalance >= 0 ? minimumBalance : 1000.0,
        super.withoutInitialBalance(accountID, owner: owner) {
    if (initialBalance >= _minimumBalance) {
      balance = initialBalance;
    } else {
      print(
        'تنبيه: الرصيد الابتدائي ($initialBalance) أقل من الحد الأدنى ($_minimumBalance). تم ضبط الرصيد على الحد الأدنى.',
      );
      balance = _minimumBalance;
    }
  }

  double get minimumBalance => _minimumBalance;
  set minimumBalance(double value) {
    if (value >= 0 && balance >= value) {
      _minimumBalance = value;
    } else {
      print('لا يمكن تعيين حد أدنى سالب أو أكبر من الرصيد الحالي.');
    }
  }

  @override
  String get accountType => 'Savings Bank Account';

  @override
  bool withdraw(double amount) {
    if (amount <= 0) {
      print('خطأ: مبلغ السحب يجب أن يكون أكبر من الصفر.');
      return false;
    }
    if (balance - amount < _minimumBalance) {
      print(
        'فشل السحب: لا يمكن أن يقل الرصيد عن الحد الأدنى ($_minimumBalance L.E). الرصيد الحالي: $balance L.E',
      );
      return false;
    }
    balance -= amount;
    print('تم سحب $amount L.E بنجاح. الرصيد الحالي: $balance L.E');
    return true;
  }

  @override
  bool deposit(double amount) {
    if (amount < 100.0) {
      print('فشل الإيداع: الحد الأدنى للإيداع في حساب التوفير هو 100 L.E.');
      return false;
    }
    balance += amount;
    print('تم إيداع $amount L.E بنجاح. الرصيد الحالي: $balance L.E');
    return true;
  }

  @override
  void displayDetails() {
    super.displayDetails();
    print('الحد الأدنى للرصيد: $_minimumBalance L.E');
  }
}