import 'package:dailydrinkcounter/components/ContainerCoffee.dart';
import 'package:dailydrinkcounter/components/buttons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  String text1 = " Start your first cup!";

  void changeText1() {
    if (counter == 0) {
      text1 = "Start your first cup!";
    } else if (counter < 3) {
      text1 = "Keep Going 💪";
    } else if (counter < 5) {
      text1 = "Almost there 4! 🔥";
    } else if (counter == 5) {
      text1 = "Daily Goal Reached! 🎉";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: Color(0xFF2E7D32),
        title: Text(
          "Daily Drink Counter",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/Pastel Green Coffee Hydration Background.png",
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            children: [
              SizedBox(height: 30),
              Containercoffee(),
              SizedBox(height: 20),

              Container(
                width: double.infinity,
                constraints: BoxConstraints(minHeight: 450),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Color(0xFFC8E6C9), width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 30,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 30),

                      Text(
                        "Cups Consumed",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 35),

                      Text(
                        "$counter",
                        style: TextStyle(
                          fontSize: 70,
                          color: Color(0xFF2E7D32),
                        ),
                      ),

                      SizedBox(height: 15),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: Color(0xFFC8E6C9),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          text1,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ),

                      SizedBox(height: 45),

                      Row(
                        children: [
                          Expanded(
                            child: Buttons(
                              textIcon: '-1 Cup',
                              backgroundIcon: Color(0xFFE57373),
                              foreground: Colors.white,
                              onPressed: () {
                                setState(() {
                                  if (counter > 0) counter--;
                                  changeText1();
                                });
                              },
                              paddingButtonHorizental:40 ,
                              paddingButtonVertical:15 ,
                            ),
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Buttons(
                              textIcon: '+1 Cup',
                              backgroundIcon: Color(0xFF2E7D32),
                              foreground: Colors.white,
                              onPressed: () {
                                setState(() {
                                  if (counter < 5) counter++;
                                  changeText1();
                                });
                              }, paddingButtonHorizental: 40, paddingButtonVertical: 15,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child:
                         ElevatedButton(
                          onPressed: () {
                            setState(() {
                              counter = 0;
                              changeText1();
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Color(0xFF2E7D32),
                            padding: EdgeInsets.symmetric(vertical: 14),
                            elevation: 3,
                            side: BorderSide(
                              color: Color(0xFF81C784),
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            "Reset",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
