import 'dart:math';

void main() {
  //Factory Method
  print('\n1. FACTORY METHOD:');
  final DocumentFactory pdfFactory = PdfFactory();
  final DocumentFactory wordFactory = WordFactory();
  
  final Document pdf = pdfFactory.createDocument();
  final Document word = wordFactory.createDocument();
  pdf.open();
  word.open();
  
  //Builder
  print('\n2. BUILDER:');
  final Computer gamingPc = ComputerBuilder()
    .setCpu('Intel i7')
    .setRam('32GB DDR5')
    .setStorage('1TB SSD')
    .setGpu('RTX 5070ti')
    .build();
  print(gamingPc);
  
  //Adapter
  print('\n3. ADAPTER:');
  final OldPaymentSystem oldSystem = OldPaymentSystem();
  final PaymentProcessor adapter = PaymentAdapter(oldSystem);
  adapter.processPayment(100.0);
  
  //Decorator
  print('\n4. DECORATOR:');
  Coffee coffee = SimpleCoffee();
  print('${coffee.getDescription()} - \$${coffee.getCost()}');
  
  coffee = MilkDecorator(coffee);
  print('${coffee.getDescription()} - \$${coffee.getCost()}');
  
  coffee = SugarDecorator(coffee);
  print('${coffee.getDescription()} - \$${coffee.getCost()}');
  
  //Strategy
  print('\n5. STRATEGY:');
  final data = List<int>.generate(10,(data) => data = Random().nextInt(100));
  print('Исходные данные: $data');
  
  final Sorter sorter = Sorter();
  sorter.setStrategy(BubbleSortStrategy());
  print('Bubble Sort: ${sorter.sort(data)}');
  
  sorter.setStrategy(QuickSortStrategy());
  print('Quick Sort: ${sorter.sort(data)}');
  
  //Observer
  print('\n6. OBSERVER:');
  final NewsPublisher publisher = NewsPublisher();
  publisher.attach(EmailObserver('user@example.com'));
  publisher.attach(SmsObserver('+1234567890'));
  
  publisher.publishNews('Вышла новая версия Dart!');
  
  final EmailObserver adminObserver = EmailObserver('admin@example.com');
  publisher.attach(adminObserver);
  publisher.publishNews('Обновление системы завершено');
  
  publisher.detach(adminObserver);
  publisher.publishNews('Администратор отписался');
}

// ПОРОЖДАЮЩИЕ ПАТТЕРНЫ (Creational Patterns)

// FACTORY METHOD (Фабричный метод)
// Принцип: Определяет интерфейс для создания объекта, но позволяет подклассам
// решать, какой класс инстанцировать. Инкапсулирует создание объектов.
// Применимость: Когда класс не может заранее знать, объекты каких классов ему нужно создавать

abstract class Document {
  void open();
  void save();
}

class PdfDocument extends Document {
  @override
  void open() => print('Открыт PDF документ');
  
  @override
  void save() => print('Сохранен PDF документ');
}

class WordDocument extends Document {
  @override
  void open() => print('Открыт Word документ');
  
  @override
  void save() => print('Сохранен Word документ');
}

abstract class DocumentFactory {
  Document createDocument();
}

class PdfFactory extends DocumentFactory {
  @override
  Document createDocument() => PdfDocument();
}

class WordFactory extends DocumentFactory {
  @override
  Document createDocument() => WordDocument();
}

//BUILDER (Строитель)
// Принцип: Разделяет конструирование сложного объекта от его представления,
// позволяя использовать один и тот же процесс конструирования для разных представлений.
// Применимость: Когда процесс создания объекта состоит из множества шагов,
// и нужно создавать объекты с разными конфигурациями

class Computer {
  final String? cpu;
  final String? ram;
  final String? storage;
  final String? gpu;
  
  Computer({this.cpu, this.ram, this.storage, this.gpu});
  
  @override
  String toString() => 'Computer(cpu: $cpu, ram: $ram, storage: $storage, gpu: $gpu)';
}

class ComputerBuilder {
  String? _cpu;
  String? _ram;
  String? _storage;
  String? _gpu;
  
  ComputerBuilder setCpu(String cpu) {
    _cpu = cpu;
    return this;
  }
  
  ComputerBuilder setRam(String ram) {
    _ram = ram;
    return this;
  }
  
  ComputerBuilder setStorage(String storage) {
    _storage = storage;
    return this;
  }
  
  ComputerBuilder setGpu(String gpu) {
    _gpu = gpu;
    return this;
  }
  
  Computer build() => Computer(
    cpu: _cpu,
    ram: _ram,
    storage: _storage,
    gpu: _gpu,
  );
}

// СТРУКТУРНЫЕ ПАТТЕРНЫ (Structural Patterns)

// ADAPTER (Адаптер)
// Принцип: Позволяет объектам с несовместимыми интерфейсами работать вместе,
// оборачивая объект адаптером, который переводит вызовы в понятный формат.
// Применимость: Когда нужно использовать существующий класс, но его интерфейс
// не соответствует требуемому

// Старый интерфейс (несовместимый)
class OldPaymentSystem {
  void payInDollars(double amount) {
    print('Оплата в долларах: \$$amount');
  }
}

// Новый интерфейс (требуемый)
abstract class PaymentProcessor {
  void processPayment(double amount);
}

// Адаптер
class PaymentAdapter extends PaymentProcessor {
  final OldPaymentSystem _oldSystem;
  
  PaymentAdapter(this._oldSystem);
  
  @override
  void processPayment(double amount) {
    // Конвертируем в доллары и используем старую систему
    _oldSystem.payInDollars(amount);
  }
}

// DECORATOR (Декоратор)
// Принцип: Динамически добавляет объекту новые обязанности. Является гибкой
// альтернативой наследованию для расширения функциональности.
// Применимость: Когда нужно динамически добавлять функциональность объектам
// без изменения их структуры

abstract class Coffee {
  String getDescription();
  double getCost();
}

class SimpleCoffee extends Coffee {
  @override
  String getDescription() => 'Простой кофе';
  
  @override
  double getCost() => 2.0;
}

abstract class CoffeeDecorator extends Coffee {
  final Coffee coffee;
  
  CoffeeDecorator(this.coffee);
}

class MilkDecorator extends CoffeeDecorator {
  MilkDecorator(super.coffee);
  
  @override
  String getDescription() => '${coffee.getDescription()}, молоко';
  
  @override
  double getCost() => coffee.getCost() + 0.5;
}

class SugarDecorator extends CoffeeDecorator {
  SugarDecorator(super.coffee);
  
  @override
  String getDescription() => '${coffee.getDescription()}, сахар';
  
  @override
  double getCost() => coffee.getCost() + 0.2;
}

// ПОВЕДЕНЧЕСКИЕ ПАТТЕРНЫ (Behavioral Patterns)

// STRATEGY (Стратегия)
// Принцип: Определяет семейство алгоритмов, инкапсулирует каждый из них и делает
// их взаимозаменяемыми. Позволяет выбирать алгоритм во время выполнения.
// Применимость: Когда есть несколько способов выполнения задачи и нужно
// выбирать алгоритм динамически

abstract class SortStrategy {
  List<int> sort(List<int> data);
}

class BubbleSortStrategy extends SortStrategy {
  @override
  List<int> sort(List<int> data) {
    final List<int> result = List.from(data);
    for (int i = 0; i < result.length - 1; i++) {
      for (int j = 0; j < result.length - i - 1; j++) {
        if (result[j] > result[j + 1]) {
          final int temp = result[j];
          result[j] = result[j + 1];
          result[j + 1] = temp;
        }
      }
    }
    return result;
  }
}

class QuickSortStrategy extends SortStrategy {
  @override
  List<int> sort(List<int> data) {
    if (data.length <= 1) return data;
    
    final int pivot = data[data.length ~/ 2];
    final List<int> less = [];
    final List<int> equal = [];
    final List<int> greater = [];
    
    for (int element in data) {
      if (element < pivot) {
        less.add(element);
      } else if (element > pivot) {
        greater.add(element);
      } else {
        equal.add(element);
      }
    }
    
    return [...QuickSortStrategy().sort(less), ...equal, ...QuickSortStrategy().sort(greater)];
  }
}

class Sorter {
  SortStrategy? _strategy;
  
  void setStrategy(SortStrategy strategy) {
    _strategy = strategy;
  }
  
  List<int> sort(List<int> data) {
    if (_strategy == null) {
      throw Exception('Стратегия не установлена');
    }
    return _strategy!.sort(data);
  }
}

// OBSERVER (Наблюдатель)
// Принцип: Определяет зависимость "один ко многим" между объектами так,
// что при изменении состояния одного объекта все зависящие от него объекты
// получают уведомление и обновляются автоматически.
// Применимость: Когда изменение состояния одного объекта требует изменения
// других объектов, и количество объектов заранее неизвестно

abstract class Observer {
  void update(String message);
}

class EmailObserver implements Observer {
  final String email;
  
  EmailObserver(this.email);
  
  @override
  void update(String message) {
    print('Email на $email: $message');
  }
}

class SmsObserver implements Observer {
  final String phone;
  
  SmsObserver(this.phone);
  
  @override
  void update(String message) {
    print('SMS на $phone: $message');
  }
}

class Subject {
  final List<Observer> _observers = [];
  
  void attach(Observer observer) {
    _observers.add(observer);
  }
  
  void detach(Observer observer) {
    _observers.remove(observer);
  }
  
  void notifyObservers(String message) {
    for (final Observer observer in _observers) {
      observer.update(message);
    }
  }
}

class NewsPublisher extends Subject {
  void publishNews(String news) {
    print('Опубликована новость: $news');
    notifyObservers(news);
  }
}


