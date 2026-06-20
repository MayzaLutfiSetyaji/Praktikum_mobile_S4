import 'package:flutter/material.dart';
import 'quiz_brain.dart';

QuizBrain quizBrain = QuizBrain();

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Quiz(),
        ),
      ),
    ),
  );
}

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
List<Widget> scoreKeeper = [];

void checkAnswer(bool userPickedAnswer) {
  print(userPickedAnswer);
  bool correctAnswer = quizBrain.getCorrectAnswer();

  setState(() {
  if (correctAnswer == correctAnswer) {
    scoreKeeper.add(Icon(
      Icons.check,
      color: Colors.green
    ));
  } else {
   scoreKeeper.add(Icon(
    Icons.close,
    color: Colors.red
   ));
  }
    
});

  setState(() {
    quizBrain.nextQuestion();
  });
}

// List<String> questions = [
//   "Jika perut sudah lapar, maka kita bisa mengubahnya menjadi mode getar agar tidak berisik",
//   "Alasan lari pagi sangat melelahkan karena semalam makan mie instan dengan nasi",
//   "Darah warnanya hijau"
// ];

// List<bool> answer = [
//   false,
//   true,
//   false
// ];

// Question q1 = Question(
//   q: "Jika perut sudah lapar, maka kita bisa mengubahnya menjadi mode getar agar tidak berisik",
//   a: false
// );





  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizBrain.getQuestiontext(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25.0,
                  color: Colors.white,
                ),
              ),
            ), 
          ), 
        ),
        GestureDetector(
          onTap: () {
           checkAnswer(true);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(5),
            ),
          margin: EdgeInsets.all(15),
          height: 100,
          width: double.infinity,
          child: Center(
            child: Text(
              "True",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20
              ),
            ) 
          ),
          ),
        ),
        GestureDetector(
          onTap: () {
            checkAnswer(false);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(5),
            ),
          margin: EdgeInsets.all(15),
          height: 100,
          width: double.infinity,
          child: Center(
            child: Text(
              "False",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20
              ),
            ) 
          ),
          ),
        ),
        Row(
          children: scoreKeeper,
        )
      ],
    );
  }
}


