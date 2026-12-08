import 'dart:math';

class NumberGeneratorModel {
  int firstNumber = 0;
  int secondNumber = 0;

  void generateNumbers() {
    final random = Random();

    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;

    while (firstNumber == secondNumber) {
      secondNumber = random.nextInt(100) + 1;
    }
  }

  bool checkAnswer(int number) {
    return number == max(firstNumber, secondNumber);
  }
}
