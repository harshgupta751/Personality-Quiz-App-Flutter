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
      'question': 'What is your favourite color?',
      'answer': ['Black', 'Red', 'Green', 'White'],
  },
  {
      'question': 'What is your favourite animal?',
      'answer': ['Rabbit', 'Snake', 'Elephant', 'Lion'],
  },
  {
      'question': 'What is your favourite dish?',
      'answer': ['Pizza', 'Burger', 'Pasta', 'Rice'],
  },
];

var questionIndex = 0;


void handleSelect(){
setState(()=> questionIndex= questionIndex + 1
);

}

void handleReset(){
  setState(()=> questionIndex=0);
}





@override
Widget build(BuildContext context){
return MaterialApp(home: Scaffold(
  appBar: AppBar(
    title: Text("Personality Quiz App"),
  ),
  body: questionIndex < questions.length ? 
        Column(
          children: <Widget>[
            SizedBox(height: 20,),
            Text(questions[questionIndex]["question"] as String, 
            style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20,),
          ...((questions[questionIndex]["answer"] as List<String>).map((option)=> Container(
            margin: EdgeInsets.all(10),
            width: double.infinity,
            child: ElevatedButton(onPressed: handleSelect, child: Text(option)),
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
              ElevatedButton(onPressed: handleReset, child: Text("Restart Quiz"))
            ],
          ),

        )
        ,

),);

}

}