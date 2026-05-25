import 'package:collection/collection.dart';

double average_new(List<int> l)
{
  return l.sum/l.length;

}

int max_new(List<int> l)
{
  int res=-10000000;
  for(int i =0; i< l.length;i++)
  {
    if (res<l[i]){res=l[i];}
  }
  return res;
}

void main()
{
  final numbers = [1, 6, 4, 9, 8, 8, 0, 1, 2, 15, 16, 21, 29, 7, 4, 32, 26, 90, 87, 2];
  numbers.add(123);
  numbers.insert(0,124);
  numbers.insert(7,125);
  numbers.remove(123);
  numbers.removeLast();
  numbers. removeAt(0);
  numbers.average;
  numbers.max;
}


