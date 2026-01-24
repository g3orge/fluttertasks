void main() {
  final stack = Stack<int>();
  //stack.pop();
  stack.push(3);
  stack.push(2);
  stack.push(1);
  stack.push(4);

  print(stack.toString());
  stack.pop();
  print(stack.toString());
  print(stack.peek());

  final que = Queue<int>();
  que.enqueue(2);
  que.enqueue(3);
  que.enqueue(4);
  que.enqueue(1);
  que.enqueue(22);
  que.enqueue(33);

  print(que.toString());

  que.dequeue();
  que.dequeue();
  print(que.toString());
  print(que.peek());

}

class Stack<T> {
  final List<T> _items = [];

  void push(T t) {
    _items.add(t);
  }

  void pop() {
    if(isNotEmpty()) {
      _items.remove(_items[_items.length - 1]);
    } else {
      throw ('stack is empty');
    }
  }

  T peek() {
    if(isNotEmpty()) {
      return _items[_items.length - 1];
    } else {
      throw ('stack is empty');
    }
  }

  bool isEmpty() => _items.isEmpty;
  bool isNotEmpty() => _items.isNotEmpty;

  String toString() => '${_items.join(' ')}';
}

class Queue<T> {
  final List<T> _items = [];

  void enqueue(T t) {
    _items.add(t);
  }

  void dequeue() {
    if(isEmpty()) {
      throw('queue is empty');
    }
    _items.removeAt(0);
  }

  T peek() {
    if(isEmpty()) {
      throw('queueu is empty');
    }
    return _items.first;
  }

  bool isEmpty() => _items.isEmpty;
  bool isNotEmpty() => _items.isNotEmpty;

  String toString() => '${_items.join(' ')}';
}