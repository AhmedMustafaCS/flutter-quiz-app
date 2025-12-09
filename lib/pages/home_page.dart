import 'package:flutter/material.dart';
import 'package:flutter_quiz_app/models/answer_item_model.dart';
import 'package:flutter_quiz_app/widgets/answer_item.dart';
import 'package:flutter_quiz_app/models/question_item_model.dart';
import 'package:flutter_quiz_app/widgets/questions_item.dart';
import 'package:flutter_quiz_app/widgets/total_score_part.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int QuestionIndex = 0, myTotalScore = 0;
  int answerChosen = -1;
  int resultedScore = questions.length * 10;
  bool showTotalScore = false;
  bool selectAnswer = false;

  @override
  Widget build(BuildContext context) {
    showTotalScore = myTotalScore >= resultedScore;
    debugPrint("total Score: $myTotalScore");
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.blue,
      //   title: const Text('Quiz App'),
      //   centerTitle: true,
      // ),
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: SafeArea(
            child: !showTotalScore
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BackButton(
                        onPressed: () {
                          setState(() {
                            if (QuestionIndex > 0) {
                              QuestionIndex--;
                              myTotalScore -= 10;
                              answerChosen = -1;
                            }
                          });
                        },
                      ),
                      QuestionsItem(questionItem: questions[QuestionIndex]),
                      const SizedBox(
                        height: 33.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 7, left: 20),
                        child: Row(
                          children: [Text('step ${QuestionIndex + 1} ', style: Theme.of(context).textTheme.titleMedium), Text('of ${questions.length}', style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.grey))],
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: LinearProgressIndicator(
                          value: (QuestionIndex + 1) / questions.length,
                          color: Colors.green,
                          minHeight: 1.9,
                          backgroundColor: Colors.grey.shade50,
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          children: List.generate(
                              questions[QuestionIndex].availableAnswers.length,
                              (index) => AnswerItem(
                                    answerMap: questions[QuestionIndex].availableAnswers[index],
                                    isAnswerChosen: answerChosen == index,
                                    QuestionIndexChangeCallBack: () {
                                      setState(() {
                                        answerChosen = index;
                                        selectAnswer = true;
                                      });
                                    },
                                  )),
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                          height: 60,
                          width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                              onPressed: () {
                                if (selectAnswer) {
                                  if (questions.length - 1 > QuestionIndex) {
                                    setState(() {
                                      QuestionIndex++;
                                    });
                                  }
                                  setState(() {
                                    myTotalScore += 10;
                                    answerChosen = -1;
                                  });
                                  selectAnswer = false;
                                }
                              },
                              child: const Text(
                                'Next',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ))
                    ],
                  )
                : TotalScorePart(
                    myTotalScore: myTotalScore,
                    resetQuizOnpressed: () {
                      setState(() {
                        QuestionIndex = 0;
                        myTotalScore = 0;
                      });
                    },
                  )),
      ),
    );
  }
}
