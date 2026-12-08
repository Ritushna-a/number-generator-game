import 'package:material_ui/material_ui.dart';

class NumberBoxWidget extends StatelessWidget {
  const new({
    super.key,
    required this.number,
    required this.onPressed,
    required this.isSelected,
    required this.isCorrect,
  });

  final int number;
  final VoidCallback? onPressed;
  final bool isSelected;
  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 120,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? (isCorrect ? Colors.green[200] : Colors.red[200])
                : Colors.pink[100],
            foregroundColor: Colors.black,
            textStyle: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
              side: BorderSide(color: Colors.black),
            ),
          ),
          onPressed: onPressed,
          child: Text('$number'),
        ),
      ),
    );
  }
}
