import 'package:flutter/material.dart';
import 'package:numsisconvertor/screens/calculator.dart';

class NumSysCal extends StatelessWidget{
  const NumSysCal({super.key});

  @override

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StartScreen(),
    );
  }
}

class StartScreen  extends StatefulWidget{
  const StartScreen({super.key});
  @override
  State<StartScreen>createState() => _StartScreen();
}

class _StartScreen extends State<StartScreen>{
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>Calculator(),
        ),
      );
    });
  }


  @override
  Widget build(BuildContext context){
    return
      Scaffold(
        body: Center(
          child: Column( mainAxisAlignment: MainAxisAlignment.center,
          children:[

          // Logo 
          Image.asset("assets/images/cal2.png",
          width: MediaQuery.of(context).size.width * 0.4 ,),

          SizedBox(
            height: 10,
          ),
          
          Text(
            "Num Sys Cal",
            style: TextStyle(
              fontFamily: "Toon",
              fontSize: 30
         ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.1 ,
            ),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
