import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  List<int> parseInput(String text) {
    var list = text.split(",").map(int.parse).toList();
    return list;
  }

  int _calculateInput(List<int> array) {
    var x = array[0]% 2 == 0;
    var y = array[1]% 2 == 0;

    if(x && y) {
      return array.firstWhere((element) => element%2!=0);
    }
    if(!x && !y) {
      return array.firstWhere((element) => element%2==0);
    }
    var z = array[2]%2==0;
    return x == z ? array[1] : array[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recruitment Task")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              textAlign: TextAlign.center,
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Input values",
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                final list = parseInput(controller.text);
                final result = _calculateInput(list);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultWidget(value: "$result"),
                  ),
                );
              },
              child: const Text("Wyszukaj"),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultWidget extends StatelessWidget {
  final String value;

  const ResultWidget({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(
          value,
          style: const TextStyle(fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
