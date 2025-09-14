import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.white, fontFamily: 'Michroma'),
          bodyMedium: TextStyle(color: Colors.white, fontFamily: 'Michroma'),
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: screenWidth * 0.05,
              right: screenWidth * 0.05,
              top: screenHeight * 0.05,
              bottom: screenHeight * 0.05,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Image.asset('assets/images/logo.png', width: 80, fit: BoxFit.contain),
                      Image.asset('assets/images/burger_menu.png', width: 25, fit: BoxFit.contain),
                    ],
                  ),
                  const SizedBox(height: 100),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Adrenaline Rush',
                          style: TextStyle(color: Colors.white, fontSize: 15, fontFamily: 'Michroma'),
                        ),
                        SizedBox(height: 40),
                        Image(
                          image: AssetImage('assets/images/adrenaline_white1.png'),
                          width: 100,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(height: 50),
                        Text(
                          'NUTRITIONAL INFORMATION',
                          style: TextStyle(color: Colors.white, fontSize: 10, fontFamily: 'Michroma'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: Container(
                      width: 215,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 80, 
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('54 CAL', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 7),
                                Text('Calories', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 20),
                                Text('240 MG', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 7),
                                Text('Taurine', style: TextStyle(fontSize: 10, color: Colors.white)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20), 
                          SizedBox(
                            width: 80,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('0.449 ML', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 7),
                                Text('Milliliters', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 20),
                                Text('135 MG', style: TextStyle(fontSize: 10, color: Colors.white)),
                                SizedBox(height: 7),
                                Text('Caffeine', style: TextStyle(fontSize: 10, color: Colors.white)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20), 
                          RotatedBox(
                            quarterTurns: 3,
                            child: const Text(
                              'CALCULATOR',
                              style: TextStyle(fontSize: 9, color: Colors.white),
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
        ),
      ),
    );
  }
}
