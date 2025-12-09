import 'package:flutter/material.dart';
import 'package:flutter_quiz_app/models/question_item_model.dart';

class QuestionsItem extends StatelessWidget {
  final QuestionItemModel questionItem;
  const QuestionsItem({super.key, required this.questionItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            questionItem.title,
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  color: Colors.black,
                ),
          ),
         const SizedBox(
          height: 12.0,

          ),
          Text(
            'Answer and get points',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }
}
