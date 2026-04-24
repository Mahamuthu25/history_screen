import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HistoryScreen(),
    );
  }
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> historyList = [
      "35th Edition Medicall Kolkata",
      "36th Edition Medicall Mumbai",
      "Hyderabad - 2024",
      "38th Edition Medicall Chennai",
      "39th Edition Medicall New Delhi",
      "40th Edition Medicall Kolkata",
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        title: const Text("My History"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: historyList.length,
        itemBuilder: (context, index) {
          return historyItem(context, historyList[index]);
        },
      ),
    );
  }

  /// 🔥 Fixed Item UI
  Widget historyItem(BuildContext context, String text) {
    final width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () {},
      child: Container(
        height: 60, // 👈 VERY IMPORTANT (fix error)
        margin: const EdgeInsets.symmetric(vertical: 6),

        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: Colors.red,width: 2)),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// 📄 Text
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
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