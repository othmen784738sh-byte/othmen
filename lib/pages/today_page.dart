import 'package:flutter/material.dart';

class TodayPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        title: const Text("اليوم"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          "صفحة اليوم",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}
