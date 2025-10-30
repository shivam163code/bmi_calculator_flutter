import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const MyHomePage(title: 'BMI CALCULATOR'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result = "";
  var bgcolor = Colors.lightBlue.shade100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI calculator",style: TextStyle(fontSize: 36,fontWeight: FontWeight.w300, color: Colors.blueAccent.shade200,fontStyle: FontStyle.italic ) ),
      ),
      body: 
      Container(
        color: bgcolor,
        child: Center(
          child: Container(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("BMI",style:TextStyle(fontSize: 34,fontWeight: FontWeight.w700)),

                SizedBox(height: 21,),

                TextField(
                  controller: wtController,
                  decoration: InputDecoration(
                    label: Text("enter your weight in kg"),
                    prefixIcon: Icon(Icons.line_weight),

                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 11,),
                TextField(
                  controller: ftController,
                  decoration: InputDecoration(
                    label: Text("enter your height in feet "),
                    prefixIcon: Icon(Icons.height_outlined)
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 11,),

                TextField(
                  controller: inController,
                  decoration: InputDecoration(
                    label: Text("enter your height in inch "),
                    prefixIcon: Icon(Icons.height_sharp)
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(height: 16,),

                ElevatedButton(onPressed: (){
                  var wt = wtController.text.toString();
                  var ft = ftController.text.toString();
                  var inch = inController.text.toString();

                  if(wt!=""&& ft!=""&& inch!=""){

                    // BMI calculation
                    var iWt = int.parse(wt);
                    var ift = int.parse(ft);
                    var iINch = int.parse(inch);

                    var tInch = (ift*12)+ iINch;
                    var tCm = tInch*2.54;
                    var tM = tCm/100;

                    var bmi = iWt/(tM*tM);
                    var msg = "";

                    if(bmi>25){
                      msg = "you are over weight";
                      bgcolor = Colors.orange.shade200;

                    }else if(bmi<18){
                      msg = "you are underweight";
                      bgcolor = Colors.red.shade200;

                    }else{
                      msg = "you are Healthy";
                      bgcolor= Colors.green.shade200;

                    }

                    setState(() {
                      result = "$msg \n Your bmi is ${bmi.toStringAsFixed(2)}";
                    });




                  }else{
                    setState(() {
                      result = "please fill all the required blanks";

                    });
                  }

                }, child: Text("Calculate")),

                SizedBox(height: 12,),
                Text(result, style: TextStyle(fontSize: 16,),)
              ],
            ),
          ),
        ),
      )
      
      
    );
  }
}
