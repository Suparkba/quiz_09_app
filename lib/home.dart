import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late List<int> dans;
  late int selectedDan;

  @override
  void initState() {
    super.initState();
    dans = List.generate(8, (index) => index + 2); // 2단 ~ 9단
    selectedDan = dans[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${selectedDan}단')),
      body: Column(
        children: [
          SizedBox(
            height: 150,
            child: CupertinoPicker(
              itemExtent: 50,
              scrollController: FixedExtentScrollController(
                initialItem: 0,
              ),
              onSelectedItemChanged: (value) {
                setState(() {
                  selectedDan = dans[value];
                });
              },
              children: List.generate(
                dans.length,
                (index) => Center(child: Text('${dans[index]}단')),
              ),
            ),
          ),
          SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(
                  9,
                  (index) => Center(
                    child: Text(
                      '${selectedDan} x ${index + 1} = ${selectedDan * (index + 1)}',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
