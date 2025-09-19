import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final wtController = TextEditingController();
  final ftController = TextEditingController();
  final inchController = TextEditingController();
  
  String category = '';
  Color categoryColor = Colors.white;
  String bmiDescription = '';

  String result = '';

  @override
  void dispose() {
    wtController.dispose();
    ftController.dispose();
    inchController.dispose();
    super.dispose();
  }

  void _calculateBmi() {
    var wt = wtController.text.trim();
    var ft = ftController.text.trim();
    var inc = inchController.text.trim();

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
        bmiDescription = 'Please enter valid numbers';
        categoryColor = Colors.grey;
      });
      return;
    }

    final totalInc = feet * 12 + inches;
    final heightM = totalInc * 0.0254;

    if (heightM <= 0) {
      setState(() {
        result = 'Invalid';
        category = '';
        bmiDescription = 'Please enter valid height';
        categoryColor = Colors.grey;
      });
      return;
    }

    final bmi = weightKg / (heightM * heightM);
    final bmiStr = bmi.toStringAsFixed(1);

    String cat;
    String desc;
    Color catColor;

    if (bmi < 18.5) {
      cat = 'Underweight';
      desc = 'You may need to gain some weight';
      catColor = const Color(0xFF2196F3); // blue
    } else if (bmi < 25) {
      cat = 'Normal';
      desc = 'You have a healthy weight';
      catColor = const Color(0xFF4CAF50); // green
    } else if (bmi < 30) {
      cat = 'Overweight';
      desc = 'You may need to lose some weight';
      catColor = const Color(0xFFFF9800); // orange
    } else {
      cat = 'Obese';
      desc = 'You should consult with a doctor';
      catColor = const Color(0xFFF44336); // red
    }

    setState(() {
      result = bmiStr;
      category = cat;
      bmiDescription = desc;
      categoryColor = catColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Result Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      result.isEmpty ? Colors.blue : categoryColor,
                      result.isEmpty ? Colors.blue.shade300 : categoryColor.withOpacity(0.7),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: (result.isEmpty ? Colors.blue : categoryColor).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'Your BMI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            result.isEmpty ? '00.0' : result,
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              category.isEmpty ? 'Calculate your BMI' : category,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (bmiDescription.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              bmiDescription,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Input Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Enter your details',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: ftController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Feet',
                                prefixIcon: const Icon(Icons.height),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: inchController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Inches',
                                prefixIcon: const Icon(Icons.height),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: wtController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Weight (kg)',
                          prefixIcon: const Icon(Icons.monitor_weight_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _calculateBmi,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Calculate BMI',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // BMI Scale Card
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'BMI Scale',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildScaleItem('Underweight', '< 18.5', const Color(0xFF2196F3)),
                      _buildScaleItem('Normal', '18.5 - 24.9', const Color(0xFF4CAF50)),
                      _buildScaleItem('Overweight', '25 - 29.9', const Color(0xFFFF9800)),
                      _buildScaleItem('Obese', '≥ 30', const Color(0xFFF44336)),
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

  Widget _buildScaleItem(String label, String range, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Text(
            range,
            style: TextStyle(
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
