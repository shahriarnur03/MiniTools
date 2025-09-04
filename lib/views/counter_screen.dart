import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  var count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Counter',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 50,
                color: Colors.teal,
              ),
            ),
            SizedBox(height: 10),
            Text(
              '$count',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 100,
                color: Colors.teal,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 50,
              width: 110,
              child: ElevatedButton(
                onPressed: () {
                  count++;
                  setState(() {});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white70,
                  padding: EdgeInsets.all(10),
                  side: BorderSide(
                    color: const Color.fromARGB(255, 129, 186, 180),
                    width: 2,
                  ),
                ),
                child: Text(
                  'Increment',
                  style: TextStyle(
                    color: Colors.teal[900],
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 110,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    count = 0;
                  });
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 196, 196),
                  padding: EdgeInsets.all(10),
                  side: BorderSide(
                    color: const Color.fromARGB(255, 243, 128, 120),
                    width: 2,
                  ),
                ),
                child: Text(
                  'Reset',
                  style: TextStyle(
                    color: Colors.red[900],
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
