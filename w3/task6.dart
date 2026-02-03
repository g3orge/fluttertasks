import 'dart:async';

void main() async {
  final Stream<int> stream = Stream.periodic(Duration(milliseconds: 100), (int i) => i).take(13);

  final Stream<List<int>> buff = bufferStream(stream, 3, Duration(milliseconds: 500));

  await for (final List<int> batch in buff) {
    print(batch);
  }
}

Stream<List<T>> bufferStream<T>(Stream<T> stream, int maxSize, Duration timeout) {
  final StreamController<List<T>> controller = StreamController<List<T>>();
  final List<T> buffer = [];
  Timer? timer;

  stream.listen(
    (T event) {
      buffer.add(event);
      if (buffer.length >= maxSize) {
        timer?.cancel();
        timer = null;
        controller.add(List<T>.from(buffer));
        buffer.clear();
      } else {
        if (timer == null) {
          timer = Timer(timeout, () {
            timer = null;
            if (buffer.isNotEmpty) {
              controller.add(List<T>.from(buffer));
              buffer.clear();
            }
          });
        }
      }
    },
    onDone: () {
      timer?.cancel();
      if (buffer.isNotEmpty) {
        controller.add(List<T>.from(buffer));
        buffer.clear();
      }
      controller.close();
    },
    onError: (e) {
      controller.addError(e);
    },
  );

  return controller.stream;
}
