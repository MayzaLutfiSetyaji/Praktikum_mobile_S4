import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;

  List<Question> _questionBank = [
   Question (
    q: "Jika perut sudah lapar, maka kita bisa mengubahnya menjadi mode getar agar tidak berisik",
    a: false
   ),
   Question (
    q: "Alasan lari pagi sangat melelahkan karena semalam makan mie instan dengan nasi",
    a: true
   ),
   Question (
    q: "Darah warnanya hijau",
    a: false
   )

  ];

  void nextQuestion () {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
    print(_questionNumber);
    print(_questionBank.length);
  }

  String getQuestiontext(int questionNumber) {
    return _questionBank[_questionNumber].questionText;
  }

  bool getCorrectAnswer(int questionNumber) {
    return _questionBank[_questionNumber].questionAnswer;
  }
}