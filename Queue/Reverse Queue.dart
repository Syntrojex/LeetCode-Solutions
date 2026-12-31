import 'dart:collection';
import 'dart:io';

void reverseQueue(Queue<int> q) {
  if (q.isEmpty) {
    return;
  }

  int value = q.removeFirst(); // C++ ke front() + pop() ka kaam karta hai
  reverseQueue(q);
  q.add(value); // C++ ke push() ka kaam karta hai
}

void main() {
  Queue<int> q = Queue<int>();
  q.addAll([10, 20, 30, 40, 50]);

  stdout.write("Original: ");
  print(q.toList()); // Dart mein poori queue bina khali kiye print ho jati hai

  reverseQueue(q);

  stdout.write("Reversed: ");
  print(q.toList());
}
