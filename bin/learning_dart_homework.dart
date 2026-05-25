import 'package:learning_dart_homework/learning_dart_homework.dart' as learning_dart_homework;


void fizzbuzz (int n)
{
  for ( int i =1 ; i <= n; i++)
  {
    if (i%3==0 && i%5==0){print ("FizzBuzz, ");}
    else if (i%3==0){print ("Fizz, ");}
    else if (i%5==0){print ("Buzz, ");}
    else {print ("$i, ");}
  }
}

