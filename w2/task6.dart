import 'dart:io';

void main() {
  final Quiz quiz = Quiz();
  quiz.startQuiz();
}

class Question {
  final String text;
  final List<String> options;
  final int correctAnswer;

  Question({required this.text, required this.options, required this.correctAnswer});

  void display() {
    print('$text');
    for(int i = 0; i < options.length; i++) {
      print('${i + 1}. ${options[i]}');
    }
  }

  bool isCorrect(int answer) {
    return answer - 1 == correctAnswer;
  }
}

class Quiz {
  final List<Question> questions = [
    Question(
      text: 'Какая река самая длинная в мире?',
      options: ['Нил', 'Днепр', 'Амазонка', 'Неман'],
      correctAnswer: 0,
    ),
    Question(
      text: 'Кто нарисовал Мону Лизу?',
      options: ['Леонардо да Винчи', 'Донателло', 'Рафаэль Санти', 'Микеланджело Буонарроти'],
      correctAnswer: 0,
    ),
    Question(
      text: 'Какой химический символ у воды?',
      options: ['HO', 'H2O', 'H3O', 'H4O'],
      correctAnswer: 1,
    ),
    Question(
      text: 'Какой самый большой орган в теле человека?',
      options: ['Кожа', 'Мозг', 'Желудок', 'Сердце'],
      correctAnswer: 0,
    ),
  ];

  int score = 0;

  void startQuiz() {
    print('Квиз\n');

    for (int i = 0; i < questions.length; i++) {
      print('Вопрос ${i + 1} из ${questions.length}:');
      askQuestion(questions[i]);
      print('');
    }

    displayResult();
  }

  void askQuestion(Question question) {
    question.display();
    print('Введите номер ответа: ');
    
    final String? input = stdin.readLineSync();
    final int? answer = int.tryParse(input ?? '');
    
    if (answer == null || answer < 1 || answer > question.options.length) {
      print('Неверный ввод. Ответ не засчитан.\n');
      return;
    }

    if (question.isCorrect(answer)) {
      print('Правильно\n');
      score++;
    } else {
      print('Неправильно');
      print('Правильный ответ: ${question.options[question.correctAnswer]}\n');
    }
  }

  void displayResult() {
    print('Результаты квиза:');
    print('Правильных ответов: $score из ${questions.length}');
  }
}

