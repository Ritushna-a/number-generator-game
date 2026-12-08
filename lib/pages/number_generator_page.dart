import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/models/number_generator_model.dart';
import 'package:number_generator_game/widgets/my_button_widget.dart';
import 'package:number_generator_game/widgets/number_box_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final NumberGeneratorModel model = NumberGeneratorModel();

  int correct = 0;
  int incorrect = 0;
  int round = 1;
  int? selectedNumber;

  bool gameFinished = false;

  @override
  void initState() {
    super.initState();
    model.generateNumbers();
  }

  void checkAnswer(int number) {
    if (selectedNumber != null) return;

    setState(() {
      selectedNumber = number;

      if (model.checkAnswer(number)) {
        correct++;
      } else {
        incorrect++;
      }
    });
  }

  void nextRound() {
    if (round == 10) {
      setState(() {
        gameFinished = true;
      });
    } else {
      setState(() {
        round++;
        selectedNumber = null;
        model.generateNumbers();
      });
    }
  }

  void playAgain() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 1;
      selectedNumber = null;
      gameFinished = false;
      model.generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],
      appBar: AppBar(
        title: Text("Number Generator Game"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                gameFinished ? "Game Completed!" : "Round $round / 10",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              Text(
                "Which number is bigger?",
                style: TextStyle(fontSize: 20),
              ),

              Row(
                children: [
                  NumberBoxWidget(
                    number: model.firstNumber,
                    onPressed: () => checkAnswer(model.firstNumber),
                    isSelected: selectedNumber == model.firstNumber,
                    isCorrect: model.checkAnswer(model.firstNumber),
                  ),
                  NumberBoxWidget(
                    number: model.secondNumber,
                    onPressed: () => checkAnswer(model.secondNumber),
                    isSelected: selectedNumber == model.secondNumber,
                    isCorrect: model.checkAnswer(model.secondNumber),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text("Correct: $correct",
                  style: TextStyle(fontSize: 18, color: Colors.green)),

              Text("Incorrect: $incorrect",
                  style: TextStyle(fontSize: 18, color: Colors.red)),

              SizedBox(height: 15),

              if (selectedNumber != null)
                Text(
                  model.checkAnswer(selectedNumber!)
                      ? "You chose $selectedNumber - Correct!"
                      : "You chose $selectedNumber - Incorrect!",
                  style: TextStyle(fontSize: 17),
                ),

              SizedBox(height: 15),

              if (gameFinished) ...[
                Text(
                  correct >= 6 ? "You Win!" : "You Lose!",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                MyButtonWidget(text: "Play Again", onPressed: playAgain),
              ] else if (selectedNumber != null)
                MyButtonWidget(
                  text: round == 10 ? "Finish Game" : "Next Round",
                  onPressed: nextRound,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
