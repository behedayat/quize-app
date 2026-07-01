
import 'package:quiz_app/question.dart';

class QuizBrain {
  int _questionNumber = 0;

  List<Question> _questionList = [
    Question(
        questionText: "Capital of Afghanistan is Kabul Province", answer: true
    ),
    Question(
        questionText: "Afghanistan is located in South Asia ", answer: true
    ),
    Question(questionText: "Afghanistan has no mountains.", answer: false),
    Question(
      questionText: "Dari and Pashto are official languages of Afghanistan.", answer: true,
    ),
    Question(
        questionText: "Kabul is located in the nourth of Afghanistan.", answer: false
    ),
    Question(
        questionText: "Afghanistan is surrounded by water on all sides.", answer: false
    ),
    Question(
        questionText: "Kabul is one of the oldest cities in Central Asia ", answer: true
    ),
    Question(
      questionText:
      'The official language of Afghanistan is only English',
      answer: false,
    ),
    Question(
      questionText:
      'Afghanistan is landlocked country.',
      answer: true,
    ),
    Question(
      questionText:
      'The currency of Afghanistan is the Afghani.',
      answer: true,
    ),
    Question(
      questionText: 'Afghanistan uses the US Dollars as its official currency.',
      answer: false,
    ),
    Question(
      questionText:
      'Kabul has a cold winter climate.',
      answer: true,
    ),
    Question(
      questionText:
      'Herat is an important cultural and historical city.',
      answer: true,
    ),
  ];
  void nextQuestion(){
    if(_questionNumber<_questionList.length-1){
      _questionNumber++;
    }
  }
  String getQuestionText() {
    return _questionList[_questionNumber].questionText;
  }
  bool getCorrectAnswer(){
    return _questionList[_questionNumber].answer;
  }
  bool isFinished(){
    if(_questionNumber >= _questionList.length-1 ){
      print("Quize Finished");
      return true;
    }else{
      return false;
    }
  }

  void reset(){
    _questionNumber=0;
  }
  int totalQuestions(){
    return _questionList.length;
  }
}
