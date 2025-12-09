import 'package:flutter/material.dart';

class TotalScorePart extends StatelessWidget {
  final int myTotalScore;
  final VoidCallback resetQuizOnpressed;
  const TotalScorePart({super.key, required this.myTotalScore, required this.resetQuizOnpressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         const Text(
            'Congratulations!',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          const SizedBox(
            height: 8.0,
          ),
          Text(
            'your Total Score is $myTotalScore',
            style: TextStyle(
              fontSize: 18,
            ),
          ),
          TextButton(onPressed: resetQuizOnpressed, child: Text('Reset',style:Theme.of(context).textTheme.titleMedium!.copyWith(
            color:Colors.green,
          ))
          )
        ],

      ),
    );
  }
}
