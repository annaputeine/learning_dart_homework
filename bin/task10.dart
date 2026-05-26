import 'package:learning_dart_homework/learning_dart_homework.dart' as learning_dart_homework;

import 'dart:math';
import 'package:collection/collection.dart';

double averageNew(List<int> l) => l.sum / l.length;

int maxNew(List<int> l) {
  if (l.isEmpty) {
    throw Exception("List with no elements has no maximum");
  }
  int res = l[0];
  for (int i = 1; i < l.length; i++) {
    if (res < l[i]) {
      res = l[i];
    }
  }
  return res;
}

int minNew(List<int> l) {
  if (l.isEmpty) {
    throw Exception("List with no elements has no minimum");
  }
  int res = l[0];
  for (int i = 1; i < l.length; i++) {
    if (res > l[i]) {
      res = l[i];
    }
  }
  return res;
}

int count(
  List<int> l,
  int x,
) {
  int cnt = 0;
  for (int i = 0; i < l.length; i++) {
    if (x == l[i]) {
      cnt++;
    }
  }
  return cnt;
}

int sumNew(List<int> l) {
  int res = 0;
  for (int i = 0; i < l.length; i++) {
    res += l[i];
  }
  return res;
}

bool isPrime(int x) {
  for (int i = 1; i < sqrt(x) + 1; i++) {
    if (x % i == 0) {
      return false;
    }
  }
  return true;
}

void main() {
  final numbers = [8, 8, 0, 1, 2, 15, 16, 21];
  print("Initial: $numbers \n");

  numbers.add(123);
  print("123 added to end: $numbers \n");

  numbers.insert(0, 124);
  print("124 added to start: $numbers \n");

  numbers.insert(7, 125);
  print("125 insert at 7th pos: $numbers \n");

  numbers.remove(123);
  print("123 removed: $numbers \n");

  numbers.removeLast();
  print("last removed: $numbers \n");

  numbers.removeAt(0);
  print("first removed: $numbers \n");

  double avg = numbers.average;
  double avgNew = averageNew(numbers);
  print("Average: $avg, $avgNew \n");

  int mx = numbers.max;
  int mxNew = maxNew(numbers);
  print("Max: $mx, $mxNew \n");

  int mn = numbers.min;
  int mnNew = minNew(numbers);
  print("Min: $mn, $mnNew \n");

  int cnt = numbers.where((n) => n == 8).length;
  int cntNew = count(numbers, 8);
  print("Cnt for 8: $cnt, $cntNew \n");
}
