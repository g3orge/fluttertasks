import 'dart:io';
import 'dart:math';

void main() {
  //task 2
  //task2();

  //task 3
  //task3();

  //task 4
  //task4();

  //task 5
  //task5();

  //task 6
  //task6();

  //task 7
  //task7();

  //task 8
  //task8();

  //task 9
  //task9();

  //task 10
  task10();
}

void task10() {
  print('guess my number between 1 and 10');
  var rand = Random().nextInt(11);

  while(true) {
    print('enter your number: ');
    var guess = int.tryParse(stdin.readLineSync()!);

    if(guess == null) {
      print('enter a NUMBER');
      continue;
    }
    if(guess == rand) {
      print('grats u guessed my number $rand');
      break;
    }
  }
}

void task9() {
  print('enter card num');
  var cardnumber = stdin.readLineSync()!;

  if (RegExp(r'[^\d\s]').hasMatch(cardnumber)) {
    print('wrong card number');
  } else {
    var cn = cardnumber.replaceAll(RegExp(r'\D'), '');
    print(cn);

    if(cn.length < 8 || cn.length > 19) {
      print('wrong card number');
    } else {
      if(LunasAlg(cn)) {
        print('valid card');
      } else {
        print('invalid card');
      }
    }
  }
}

bool LunasAlg(String s) {
  int sum = 0;
  bool alternate = false;
  
  for (int i = s.length - 1; i >= 0; i--) {
    int digit = int.parse(s[i]);
    
    if (alternate) {
      digit *= 2;
      if (digit > 9) digit -= 9;
    }
    
    sum += digit;
    alternate = !alternate;
  }
  
  return sum % 10 == 0;
}

void task8() {
  print('enter text in english:)');
  var text = stdin.readLineSync()!;

  if(text.isEmpty) {
    print('empty text');
  } else {
    Iterable<Match> matches = RegExp(r'(\w+)').allMatches(text.toLowerCase());

    var m = <String, int>{};

    for(var match in matches) {
      String word = match.group(0)!;

      m[word] = (m[word] ?? 0) + 1;
    }
    var msorted = m.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    print('top10 words: ');
    for(int i = 0; i < (msorted.length < 10 ? msorted.length : 10); i++) {
      print('${i + 1}. ${msorted[i].key}: ${msorted[i].value}');
    }
  }
}

void task7() {
  print('enter email address: ');
  var email = stdin.readLineSync()!;
  email.trim();

  if(isValid(email)) {
    print('correct email');
  } else {
    print('wrong email');
  }
}

bool isValid(String e) {
if (e.isEmpty || e.length < 5 || e.length > 256) {
    return false;
  }

  var sobaka = e.indexOf('@');
  if(sobaka <= 0 || sobaka == e.length - 1) {
    return false;
  }

  var pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  return RegExp(pattern).hasMatch(e);
}

void task6() {
  print('enter ur birthday in this format yyyy mm dd : ');
  String bd = stdin.readLineSync()!;

  var year = int.parse(bd.substring(0, 4));
  var month = int.parse(bd.substring(5, 7));
  var day = int.parse(bd.substring(8, 10));

  var birthdate =  DateTime(year, month, day);
  var age = calculateAge(birthdate);
  print('вам ${age[0]} лет ${age[1]} месяцев ${age[2]} дней');
}

List<int> calculateAge(DateTime bd) {
  DateTime now = DateTime.now();

  int year = now.year - bd.year;
  int month = now.month - bd.month;
  int day = now.day - bd.day;

  if(day < 0) {
    month--;
    DateTime lm = DateTime(now.year, now.month, 0);
    day += lm.day;
  }

  if(month < 0) {
    year--;
    month += 12;
  }

  return [year, month, day];
}

void task5() {
  print('enter n');
  int n = int.parse(stdin.readLineSync()!);

  var timer1 = Stopwatch()..start();
  recfib(n);
  timer1.stop();

  var timer2 = Stopwatch()..start();
  fib(n);
  timer2.stop();

  print('recrusive fib time = ${timer1.elapsedMicroseconds} microsec ||| iterative fib time = ${timer2.elapsedMicroseconds} microsec');
}

int fib(int n) {
  if (n == 0 || n == 1) {
      return n;
  }

  int a = 0;
  int b = 1;
  for(int i = 2; i <= n; i++) {
    int next = a + b;
    a = b;
    b = next;
  }

  return b;
}

int recfib(int n) {
  if (n == 0 || n == 1) 
    return n;
  return recfib(n - 1) + recfib(n - 2);
}

void task3 () {
  print('enter name and surname');
  String name = stdin.readLineSync()!;
  String surname = stdin.readLineSync()!;

  String fullName = name + surname;
  print('$fullName ${fullName.toLowerCase()} ${fullName.toUpperCase()} ${fullName.length}');
}

void task4() {
  print('enter N');
  int n = int.parse(stdin.readLineSync()!);

  var nums = <int>[];
  for(int i = 0; i < n; i++) {
    nums.add(i);
  }

  print(nums);

  nums[1] = 0;
  int i = 2;
  int j = 0;

  while (i < n) {
    if (nums[i] != 0) {
      j = i + i;

      while (j < n) {
        nums[j] = 0;
        j = j + i;

      }
    }
    i += 1;
  }

  nums.removeWhere((element) => element == 0);
  print(nums);
}

void task2() {
  print('enter cels and fars ');
  var cels = double.parse(stdin.readLineSync()!);
  var fars = double.parse(stdin.readLineSync()!);

  print('F from C: ${FromC(cels)}');
  print('C from F: ${CfromF(fars)}');
}

double FromC(double cels) {
  return cels * 1.8 + 32;
}

double CfromF(double fars) {
  return (fars - 32) / 1.8;
}