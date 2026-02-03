import 'dart:async';

void main() async {
  int counter = 0;
  Future<void> doWork() async {
    counter++;
    print('выполнено: $counter');
  }

  final void Function() debouncedDoWork = debounce(doWork, Duration(milliseconds: 100));

  debouncedDoWork();
  debouncedDoWork();
  debouncedDoWork();
  await Future.delayed(Duration(milliseconds: 1000));
}

void Function() debounce(Future<void> Function() fn, Duration delay) {
  Timer? timer;

  return () {
    timer?.cancel();
    timer = Timer(delay, () {
      timer = null;
      fn();
    });
  };
}
