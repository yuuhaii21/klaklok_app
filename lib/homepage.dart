import 'package:flutter/material.dart';
import 'package:kla_klok_game/playpage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bg3.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ល្បែងខ្លាឃ្លោក',
                style: TextStyle(fontSize: 46, color: Colors.white),
              ),
              SizedBox(height: 35),
              Container(
                width: 120,
                height: 40, // a bit taller for button look
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent,
                      Color.fromARGB(255, 162, 155, 246),
                      Colors.blueAccent,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    transform: GradientRotation(45 * 3.1416 / 180),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Playpage()),
                    );
                  },
                  child: Text(
                    'លេងជាថ្មី',
                    style: TextStyle(color: Colors.white, fontSize: 18),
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
