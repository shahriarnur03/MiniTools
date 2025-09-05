import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  var wtCtrler = TextEditingController();
  var ftCtrler = TextEditingController();
  var incCtrler = TextEditingController();
  var category = '';
  Color categoryColor = Colors.white;

  var result = '';
  @override
  void dispose() {
    wtCtrler.dispose();
    ftCtrler.dispose();
    incCtrler.dispose();
    super.dispose();
  }

  void _calculateBmi() {
    var wt = wtCtrler.text.toString();
    var ft = ftCtrler.text.toString();
    var inc = incCtrler.text.toString();

    final weightKg = double.tryParse(wt);
    final feet = double.tryParse(ft);
    final inches = inc.isEmpty ? 0.0 : double.tryParse(inc);

    if (weightKg == null ||
        weightKg <= 0 ||
        feet == null ||
        feet <= 0 ||
        inches == null ||
        inches < 0) {
      setState(() {
        result = 'Invalid';
        category = '';
        categoryColor = Colors.white;
      });
      return;
    }

    final totalInc = feet * 12 + inches;
    final heightM = totalInc * 0.0254;

    if (heightM <= 0) {
      setState(() {
        result = 'Invalid';
        category = '';
        categoryColor = Colors.white;
      });
    }

    final bmi = weightKg / (heightM * heightM);
    final bmiStr = bmi.toStringAsFixed(1);

    String cat;
    Color catColor;

    if (bmi < 18.5) {
      cat = 'Underweight';
      catColor = const Color(0xFF9C27B0); // purple-ish
    } else if (bmi < 25) {
      cat = 'Normal';
      catColor = const Color(0xFF4CAF50); // green
    } else if (bmi < 30) {
      cat = 'Overweight';
      catColor = const Color(0xFFFF9800); // orange
    } else {
      cat = 'Obese';
      catColor = const Color(0xFFF44336); // red
    }

    setState(() {
      result = bmiStr;
      category = cat;
      categoryColor = catColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 80),
          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 206, 231, 243),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your BMI',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 11, 101, 255),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                // SizedBox(height: 25),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        result,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),
                      SizedBox(width: 20),
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: categoryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // SizedBox(height: 50,),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Underweight',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                      Text(
                        'Normal',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                      Text(
                        'Overweight',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                      Text(
                        'Obese',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Container(
            // margin: EdgeInsets.all(20),
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(20),
            height: 290,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 206, 231, 243),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'User Input',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 11, 101, 255),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 120,
                        child: TextField(
                          controller: ftCtrler,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            label: Text('Height(Ft)'),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 29, 133, 219),
                                width: 2,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 120,
                        child: TextField(
                          controller: incCtrler,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            label: Text('Height(inc)'),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 29, 133, 219),
                                width: 2,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    width: double.infinity,

                    child: TextField(
                      controller: wtCtrler,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        label: Text('Weight'),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 29, 133, 219),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  // padding: EdgeInsets.all(0),
                  alignment: Alignment.center,
                  child: ElevatedButton(
                    onPressed: () {
                      _calculateBmi();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      'Calculate',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
