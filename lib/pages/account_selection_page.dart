import 'package:flutter/material.dart';
import 'add_payment_account_page.dart';

class SelectAccountPage extends StatefulWidget {
  final List<Map<String, dynamic>> accounts;

  const SelectAccountPage({super.key, required this.accounts});

  @override
  State<SelectAccountPage> createState() => _SelectAccountPageState();
}

class _SelectAccountPageState extends State<SelectAccountPage> {
  late List<Map<String, dynamic>> accounts;

  @override
  void initState() {
    super.initState();
    accounts = widget.accounts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "اختر الحساب",
          style: TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.cyan),
            onPressed: () async {
              final newAccount = await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const AddPaymentAccountPage()),
              );

              if (newAccount != null && mounted) {
                setState(() {
                  accounts.add(newAccount);
                });
              }
            },
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, accounts),
            child: const Text("تم",
                style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: accounts.length,
        itemBuilder: (context, index) {
          final account = accounts[index];
          return Card(
            color: Colors.blueGrey.shade800,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading:
                  Icon(Icons.account_balance_wallet, color: account['color']),
              title: Text(account['title'],
                  style: const TextStyle(color: Colors.white, fontSize: 18)),
              subtitle: Text(account['balance'],
                  style: TextStyle(color: account['color'], fontSize: 16)),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () {
                  setState(() {
                    accounts.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
