import 'package:flutter/material.dart';
import 'package:flutter_quiz_app/models/answer_item_model.dart';

class QuestionItemModel {
  final String title;
  final List<AnswerItemModel> availableAnswers;
  QuestionItemModel({required this.title, required this.availableAnswers});
}

List<QuestionItemModel> questions = [
  QuestionItemModel(title: 'What\'s your Favourite Sport?', availableAnswers: [
    AnswerItemModel(title: 'Football', onPressed: () => debugPrint('football choice')),
    AnswerItemModel(title: 'Volleyball', onPressed: () => debugPrint('volleyball choice')),
    AnswerItemModel(title: 'Basketball', onPressed: () => debugPrint('basketball choice')),
    AnswerItemModel(title: 'Kickboxing', onPressed: () => debugPrint('kickboxing choice')),
  ]),
  QuestionItemModel(title: 'What\'s your Favourite color?', availableAnswers: [
    AnswerItemModel(title: 'White', onPressed: () => debugPrint('white choice')),
    AnswerItemModel(title: 'Red', onPressed: () => debugPrint('red choice')),
    AnswerItemModel(title: 'Blue', onPressed: () => debugPrint('blue choice')),
    AnswerItemModel(title: 'Green', onPressed: () => debugPrint('green choice'))
  ]),
  QuestionItemModel(title: 'What\'s your Favourite Language?', availableAnswers: [
    AnswerItemModel(title: 'English', onPressed: () => debugPrint('English choice')),
    AnswerItemModel(
      title: 'French',
      onPressed: () => debugPrint('french choice'),
    ),
    AnswerItemModel(
      title: 'Arabic',
      onPressed: () => debugPrint('Arabic choice'),
    ),
    AnswerItemModel(
      title: 'German',
      onPressed: () => debugPrint('German choice'),
    ),
  ]),
  QuestionItemModel(title: 'What\'s your Favourite player?', availableAnswers: [
    AnswerItemModel(title: 'Mohammed Salah', onPressed: () => debugPrint('Mohammed Salah ')),
    AnswerItemModel(title: 'Messi', onPressed: () => debugPrint('Messi ')),
    AnswerItemModel(title: 'Ronaldo', onPressed: () => debugPrint('Ronaldo')),
    AnswerItemModel(title: 'Hanland', onPressed: () => debugPrint('Hanland')),
  ]),
  QuestionItemModel(title: 'What\'s  your favourite food ?', availableAnswers: [
    AnswerItemModel(
      title: 'Meat',
      onPressed: () => debugPrint('Meat'),
    ),
    AnswerItemModel(title: 'Pizza', onPressed: () => debugPrint('pizza')),
    AnswerItemModel(title: 'Fish', onPressed: () => debugPrint('fish')),
    AnswerItemModel(title: 'Chicken', onPressed: () => debugPrint('chicken')),
  ]),
  QuestionItemModel(title: 'What\'s your favourite City?', availableAnswers: [
    AnswerItemModel(
      title: 'Madrid',
      onPressed: () => debugPrint('Madrid'),
    ),
    AnswerItemModel(title: 'London', onPressed: () => debugPrint('London')),
    AnswerItemModel(title: 'Cairo', onPressed: () => debugPrint('Cairo')),
    AnswerItemModel(title: 'Munich', onPressed: () => debugPrint('Munich')),
  ]),
  QuestionItemModel(title: 'What\'s your favourite season?', availableAnswers: [
    AnswerItemModel(title: 'Spring', onPressed: () => debugPrint('Spring')),
    AnswerItemModel(title: 'Summer', onPressed: () => debugPrint('Summer')),
    AnswerItemModel(title: 'Autumn', onPressed: () => debugPrint('Autumn')),
    AnswerItemModel(title: 'Winter', onPressed: () => debugPrint('Winter')),
  ]),
];
