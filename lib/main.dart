import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FeedbackScreen(),
    );
  }
}


class FeedbackScreen extends StatefulWidget {
  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  String name = "";
  bool isSent = false;

  TextEditingController controller = TextEditingController();

  void sendForm() {
    if (name.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Введите имя")),
      );
      return;
    }

    setState(() {
      isSent = true;
    });

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Обратная связь"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Напишите нам",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Оставьте ваше имя и мы свяжемся с вами.",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 30),

            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Ваше имя",
              ),
              onChanged: (value) {
                name = value;
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: sendForm,
              child: Text("Отправить"),
            ),

            if (isSent)
              Text(
                "Отправлено! Спасибо, $name",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}