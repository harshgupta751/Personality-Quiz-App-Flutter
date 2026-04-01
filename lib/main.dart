import 'package:flutter/material.dart';


void main() => runApp(MyApp()); 

class MyApp extends StatefulWidget{

@override
  State<StatefulWidget> createState() {

    return MyAppState();
  }

}

class MyAppState extends State<MyApp>{

final List<Map<String, Object>> questions = [
{
    'question': 'When you have an important task with a deadline, what do you usually do?',
    'answer': [
      {'text': 'I make a plan and start early', 'score': 10},
      {'text': 'I break it into parts and do it steadily', 'score': 8},
      {'text': 'I wait for motivation, then rush later', 'score': 5},
      {'text': 'I delay it until the last moment', 'score': 2},
    ],
  },
  {
    'question': 'In a group project, what role do you naturally take?',
    'answer': [
      {'text': 'I organize tasks and keep everyone aligned', 'score': 10},
      {'text': 'I actively contribute and help wherever needed', 'score': 8},
      {'text': 'I do only my assigned work quietly', 'score': 5},
      {'text': 'I avoid responsibility unless forced', 'score': 2},
    ],
  },
  {
    'question': 'How do you usually react to unexpected problems?',
    'answer': [
      {'text': 'I stay calm and look for solutions', 'score': 10},
      {'text': 'I feel stressed but still handle it', 'score': 7},
      {'text': 'I need help from others before acting', 'score': 5},
      {'text': 'I panic and avoid dealing with it', 'score': 2},
    ],
  },
  {
    'question': 'When meeting new people, you are usually:',
    'answer': [
      {'text': 'Confident and ready to start a conversation', 'score': 10},
      {'text': 'Friendly after a little warm-up time', 'score': 8},
      {'text': 'Quiet but polite', 'score': 5},
      {'text': 'Very reserved and avoid interaction', 'score': 2},
    ],
  },
  {
    'question': 'How do you make decisions?',
    'answer': [
      {'text': 'I think logically and decide with confidence', 'score': 10},
      {'text': 'I consider both logic and emotions', 'score': 8},
      {'text': 'I often ask others before deciding', 'score': 5},
      {'text': 'I keep overthinking and delay decisions', 'score': 2},
    ],
  },
  {
    'question': 'What best describes your daily routine?',
    'answer': [
      {'text': 'Structured and disciplined', 'score': 10},
      {'text': 'Mostly organized with some flexibility', 'score': 8},
      {'text': 'Random but I still manage somehow', 'score': 5},
      {'text': 'Unplanned and often messy', 'score': 2},
    ],
  },
  {
    'question': 'How do you respond to criticism?',
    'answer': [
      {'text': 'I reflect on it and improve myself', 'score': 10},
      {'text': 'I listen, though it may sting a little', 'score': 8},
      {'text': 'I usually defend myself first', 'score': 5},
      {'text': 'I take it personally and get upset', 'score': 2},
    ],
  },
  {
    'question': 'When learning something new, what is your approach?',
    'answer': [
      {'text': 'I explore deeply and practice consistently', 'score': 10},
      {'text': 'I learn step by step with patience', 'score': 8},
      {'text': 'I learn only when necessary', 'score': 5},
      {'text': 'I give up quickly if it feels difficult', 'score': 2},
    ],
  },
  {
    'question': 'How do you usually spend your free time?',
    'answer': [
      {'text': 'Doing productive hobbies or self-improvement', 'score': 10},
      {'text': 'Relaxing in a balanced way', 'score': 8},
      {'text': 'Mostly scrolling or wasting some time', 'score': 5},
      {'text': 'Completely without direction or purpose', 'score': 2},
    ],
  },
  {
    'question': 'If your plan suddenly fails, what do you do next?',
    'answer': [
      {'text': 'I quickly adapt and make a new plan', 'score': 10},
      {'text': 'I take some time, then try again', 'score': 8},
      {'text': 'I feel discouraged and slow down', 'score': 5},
      {'text': 'I stop trying for a while', 'score': 2},
    ],
  },
];

var totalScore = 0;
var questionIndex = 0;


void handleSelect(int score){

setState((){
  totalScore= totalScore + score;
questionIndex= questionIndex + 1;
}
);

}

void handleReset(){

  setState((){
    totalScore=0;
    questionIndex=0;
  });
}





@override
Widget build(BuildContext context){
return MaterialApp(home: Scaffold(
  appBar: AppBar(
    title: Container(
      width: double.infinity,
      child: Text("Personality Quiz App",
          style: TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
    ),
    ),
  ),
  body: questionIndex < questions.length ? 
        Column(
          children: <Widget>[
            SizedBox(height: 20,),
            Text("Question ${questionIndex+1}/${questions.length}",
            style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(10),
              child: Text(questions[questionIndex]["question"] as String, 
            style: TextStyle(fontSize: 24),
            ) ,
            ),
            SizedBox(height: 20,),
          ...((questions[questionIndex]["answer"] as List<Map<String, Object>>).map((option)=> Container(
            margin: EdgeInsets.all(10),
            width: double.infinity,
            child: ElevatedButton(onPressed: () => handleSelect(option["score"] as int), child: Text(option["text"] as String)),
          ))).toList()

          ],
        ) : 
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text("Quiz completed!", 
              style: TextStyle(fontSize: 25,
              fontWeight: FontWeight.bold
              ),
              ),
              SizedBox(height: 20,),
              Text("Your Score : $totalScore",
              style: TextStyle(fontSize: 20, 
              fontWeight: FontWeight.w500
              ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: handleReset, child: Text("Restart Quiz"))
            ],
          ),

        )
        ,

),);

}

}