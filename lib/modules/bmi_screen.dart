import 'dart:math';
import 'package:bmi_app1/modules/bmin_result.dart';
import 'package:flutter/material.dart';


class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  double height = 120;
  double result = 0;
  int age = 20;
  double weight = 70;
  bool isMale = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "bmi calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                    child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isMale = true;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isMale ? Colors.blue : Colors.grey),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image(
                            image: AssetImage('assests/images/male.png'),
                            height: 150,
                            width: 150,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Male',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )),
                Expanded(
                    child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isMale = false;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isMale ? Colors.grey : Colors.pink),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image(
                            image: AssetImage('assests/images/female.png'),
                            height: 150,
                            width: 150,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Female',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20)),
                child: Column(
                  children: [
                    const Text(
                      'height',
                      style: TextStyle(fontSize: 35),
                    ),
                    Text(
                      "${height.round()}",
                      style: const TextStyle(fontSize: 35),
                    ),
                    Slider(
                        activeColor: Colors.blue,
                        inactiveColor: Colors.white,
                        thumbColor: Colors.black,
                        value: height,
                        max: 220,
                        min: 120,
                        onChanged: (value) {
                          setState(() {
                            height = value;
                          });
                        }),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'age',
                            style: TextStyle(
                              fontSize: 35,
                            ),
                          ),
                          Text(
                            "${age.round()}",
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(21.0),
                            child: Center(
                              child: Row(
                                children: [
                                  FloatingActionButton(
                                    heroTag: 'age --',
                                    backgroundColor: Colors.blue,
                                    onPressed: () {
                                      setState(() {
                                        if (age > 10) {
                                          age--;
                                        }
                                      });
                                    },
                                    child: const Icon(Icons.remove),
                                  ),
                                  const SizedBox(
                                    width: 30,
                                  ),
                                  FloatingActionButton(
                                    heroTag: 'age ++',
                                    backgroundColor: Colors.blue,
                                    onPressed: () {
                                      setState(() {
                                        age++;
                                      });
                                    },
                                    child: const Icon(Icons.add),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'weight',
                            style: TextStyle(
                              fontSize: 35,
                            ),
                          ),
                          Text(
                            "${weight.round()}",
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(21.0),
                            child: Center(
                              child: Row(
                                children: [
                                  FloatingActionButton(
                                    heroTag: 'weight --',
                                    backgroundColor: Colors.blue,
                                    onPressed: () {
                                      setState(() {
                                        if (weight > 10) {
                                          weight--;
                                        }
                                      });
                                    },
                                    child: const Icon(Icons.remove),
                                  ),
                                  const SizedBox(
                                    width: 30,
                                  ),
                                  FloatingActionButton(
                                    heroTag: 'weight ++',
                                    backgroundColor: Colors.blue,
                                    onPressed: () {
                                      setState(() {
                                        weight++;
                                      });
                                    },
                                    child: const Icon(Icons.add),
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
              ],
            ),
          ),
          InkWell(
            onTap: () {
              result = weight / pow(height / 100, 2);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (BuildContext context) => BmiResult(
                            isMale: isMale,
                            weight: weight,
                            age: age,
                            height: height,
                            result: result,
                          )));
            },
            child: Container(
              color: Colors.blue,
              width: double.infinity,
              height: 80,
              child: const Center(
                  child: Text(
                "Calculate",
                style: TextStyle(fontSize: 40),
              )),
            ),
          ),
        ],
      ),
    );
  }
}
