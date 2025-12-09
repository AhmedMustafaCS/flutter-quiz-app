import 'package:flutter/material.dart';
import 'package:flutter_quiz_app/models/answer_item_model.dart';

class AnswerItem extends StatelessWidget {
  final AnswerItemModel answerMap;
  final bool isAnswerChosen;
  final VoidCallback QuestionIndexChangeCallBack;

  const AnswerItem({super.key, required this.answerMap, required this.QuestionIndexChangeCallBack, required this.isAnswerChosen});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: SizedBox(
          height: 60,
          child: InkWell(
            onTap: () {
              answerMap.onPressed();
              QuestionIndexChangeCallBack();
            },
            child: DecoratedBox(
              decoration: BoxDecoration(border: Border.all(color: Colors.black12), color: isAnswerChosen? Colors.green:Colors.white, borderRadius: BorderRadius.circular(8.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                   Icon(Icons.add, size: 33,color:isAnswerChosen ?Colors.white:Colors.black ),
                    const SizedBox(
                      width: 16,
                    ),
                    Text(answerMap.title,style:Theme.of(context).textTheme.bodyMedium!.copyWith(color:isAnswerChosen? Colors.white:Colors.black)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
