import 'package:flutter/material.dart';

class SelectAccountPage extends StatelessWidget {
  const SelectAccountPage({super.key, required List accounts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.help_outline, color: Colors.white),
          onPressed: () {
            // هنا لو تحب تضيف شرح عن الحسابات
          },
        ),
        title: const Text(
          "اختر الحساب",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "إلغاء",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Card(
            color: Colors.blueGrey.shade800,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet,
                  color: Colors.white),
              title: const Text(
                "محفظة",
                textAlign: TextAlign.right,
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              subtitle: const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "٤٠٠٬٠٠٠ د.ل",
                  style: TextStyle(
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
