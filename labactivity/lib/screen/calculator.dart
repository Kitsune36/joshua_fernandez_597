import 'package:labactivity/utils/export.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _HomepageState();
}

class _HomepageState extends State<Calculator> {
    //hold initstate
    String title = "Homepage";
    int counter = 0;

    TextEditingController number1 =TextEditingController();
    TextEditingController number2 =TextEditingController();
    double total = 0;

    @override
  void initState() {
    title = "Calculator";
    number1.text = "0";
    number2.text = "0";
    super.initState();
  }

  void addNumbers(){
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void subtractNumbers(){
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });

  }

  void multiplyNumbers(){
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });

  }


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
                child: Text(title)),
            Center(
                child: Text('$counter')),
            ElevatedButton(onPressed: (){
                addNumbers();
            }, child: Text("Add Number")),
            SizedBox(height: 20,),
            TextField(controller: number1,),
            SizedBox(height: 20,),
            TextField(controller: number2,),
            ElevatedButton(onPressed: (){
                subtractNumbers();
            }, child: Text("Subtract Number")),
            SizedBox(height: 20,),
             ElevatedButton(onPressed: (){
                multiplyNumbers();
            }, child: Text("Multiply Number")),
            SizedBox(height: 20,),
            Text('Total: $total'),
            
            

          ],
        ),
    );
  }
}