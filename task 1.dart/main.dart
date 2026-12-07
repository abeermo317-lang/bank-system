import 'dart:io';
import 'bank_account.dart';
import 'client.dart';
import 'savings_bank_account.dart';

BankAccount? findAccountById(List<BankAccount> accounts, int id) {
  for (final acc in accounts) {
    if (acc.accountID == id) {
      return acc;
    }
  }
  return null;
}

double readDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync();
    final value = double.tryParse(input?.trim() ?? '');
    if (value != null) return value;
    print('إدخال غير صحيح، من فضلك أدخل رقماً صالحاً.');
  }
}

int readInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync();
    final value = int.tryParse(input?.trim() ?? '');
    if (value != null) return value;
    print('إدخال غير صحيح، من فضلك أدخل عدداً صحيحاً.');
  }
}

String readLine(String prompt) {
  stdout.write(prompt);
  return (stdin.readLineSync() ?? '').trim();
}

void main() {
  final List<BankAccount> accounts = [];
  int nextAccountId = 1001;

  while (true) {
    print('\n================ نظام إدارة البنك ================');
    print('1. إنشاء حساب بنكي لعميل');
    print('2. عرض جميع الحسابات المتاحة');
    print('3. عرض تفاصيل حساب محدد');
    print('4. سحب مبلغ من حساب');
    print('5. إيداع مبلغ في حساب');
    print('0. خروج');

    final choice = readInt('اختر العملية: ');

    if (choice == 1) {
      final name = readLine('اسم العميل: ');
      final address = readLine('عنوان العميل: ');
      final phone = readLine('رقم هاتف العميل: ');

      print('نوع الحساب:');
      print('1. حساب أساسي (BankAccount)');
      print('2. حساب توفير (SavingsBankAccount)');
      final accType = readInt('اختر النوع: ');

      final client = Client(name, address, phone);
      late final BankAccount newAccount;

      if (accType == 2) {
        final initialBal = readDouble(
          'الرصيد الابتدائي (يجب أن يكون >= الحد الأدنى): ',
        );
        final minBal = readDouble(
          'الحد الأدنى للرصيد (أدخل 1000 للافتراضي): ',
        );
        newAccount = SavingsBankAccount(
          nextAccountId++,
          initialBal,
          minimumBalance: minBal,
          owner: client,
        );
      } else {
        final hasInitial = readInt(
          'هل تريد تحديد رصيد ابتدائي؟ (1: نعم، 2: لا واجعله 0): ',
        );
        if (hasInitial == 1) {
          final initialBal = readDouble('أدخل الرصيد الابتدائي: ');
          newAccount = BankAccount(
            nextAccountId++,
            initialBal,
            owner: client,
          );
        } else {
          newAccount = BankAccount.withoutInitialBalance(
            nextAccountId++,
            owner: client,
          );
        }
      }

      client.account = newAccount;
      accounts.add(newAccount);

      print('تم إنشاء الحساب بنجاح! رقم الحساب هو: ${newAccount.accountID}');
    } else if (choice == 2) {
      if (accounts.isEmpty) {
        print('لا توجد حسابات متاحة حالياً.');
      } else {
        print('\n--- قائمة جميع الحسابات ---');
        for (final acc in accounts) {
          final ownerName = acc.owner?.name ?? 'غير محدد';
          print(
            'ID: ${acc.accountID} | النوع: ${acc.accountType} | المالك: $ownerName | الرصيد: ${acc.balance} L.E',
          );
        }
      }
    } else if (choice == 3) {
      final id = readInt('أدخل رقم الحساب (ID): ');
      final acc = findAccountById(accounts, id);
      if (acc != null) {
        acc.displayDetails();
      } else {
        print('الحساب غير موجود.');
      }
    } else if (choice == 4) {
      final id = readInt('أدخل رقم الحساب (ID): ');
      final amount = readDouble('أدخل المبلغ المراد سحبه: ');
      final acc = findAccountById(accounts, id);
      if (acc != null) {
        acc.withdraw(amount);
      } else {
        print('الحساب غير موجود.');
      }
    } else if (choice == 5) {
      final id = readInt('أدخل رقم الحساب (ID): ');
      final amount = readDouble('أدخل المبلغ المراد إيداعه: ');
      final acc = findAccountById(accounts, id);
      if (acc != null) {
        acc.deposit(amount);
      } else {
        print('الحساب غير موجود.');
      }
    } else if (choice == 0) {
      print('تم إنهاء البرنامج.');
      break;
    } else {
      print('خيار غير صالح.');
    }
  }
}