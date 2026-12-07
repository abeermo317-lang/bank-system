import 'client.dart';

class BankAccount {
  int _accountID;
  double _balance;
  Client? _owner;

  BankAccount(
    this._accountID,
    double initialBalance, {
    Client? owner,
  })  : _balance = initialBalance >= 0 ? initialBalance : 0.0,
        _owner = owner;

  BankAccount.withoutInitialBalance(
    this._accountID, {
    Client? owner,
  })  : _balance = 0.0,
        _owner = owner;

  int get accountID => _accountID;
  set accountID(int value) => _accountID = value;

  double get balance => _balance;
  set balance(double value) {
    if (value >= 0) {
      _balance = value;
    }
  }

  Client? get owner => _owner;
  set owner(Client? value) => _owner = value;

  String get accountType => 'Basic Bank Account';

  bool withdraw(double amount) {
    if (amount <= 0) {
      print('خطأ: مبلغ السحب يجب أن يكون أكبر من الصفر.');
      return false;
    }
    if (amount > _balance) {
      print('فشل السحب: الرصيد غير كافٍ. الرصيد الحالي: $_balance L.E');
      return false;
    }
    _balance -= amount;
    print('تم سحب $amount L.E بنجاح. الرصيد الحالي: $_balance L.E');
    return true;
  }

  bool deposit(double amount) {
    if (amount <= 0) {
      print('خطأ: مبلغ الإيداع يجب أن يكون أكبر من الصفر.');
      return false;
    }
    _balance += amount;
    print('تم إيداع $amount L.E بنجاح. الرصيد الحالي: $_balance L.E');
    return true;
  }

  void displayDetails() {
    print('\n--- تفاصيل الحساب البنكي ($accountType) ---');
    print('رقم الحساب (ID): $_accountID');
    print('الرصيد الحالي: $_balance L.E');
    if (_owner != null) {
      print(
        'اسم المالك: ${_owner!.name} | الهاتف: ${_owner!.phoneNumber} | العنوان: ${_owner!.address}',
      );
    } else {
      print('المالك: غير محدد');
    }
  }
}