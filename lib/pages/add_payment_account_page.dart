import 'package:flutter/material.dart';


class AddPaymentAccountPage extends StatefulWidget {
  const AddPaymentAccountPage({Key? key}) : super(key: key);

  @override
  State<AddPaymentAccountPage> createState() => _AddPaymentAccountPageState();
}

class _AddPaymentAccountPageState extends State<AddPaymentAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _balanceController = TextEditingController();
  final TextEditingController _currencyController = TextEditingController();
  final TextEditingController _bankLinkController = TextEditingController();
  final TextEditingController _settlementController = TextEditingController();

  IconData _selectedIcon = Icons.account_balance_wallet; // الأيقونة الافتراضية

  void _openIconPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.blueGrey.shade800,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        final icons = [
          Icons.account_balance_wallet,
          Icons.credit_card,
          Icons.account_balance,
          Icons.attach_money,
          Icons.savings,
          Icons.currency_exchange,
          Icons.payments,
          Icons.shopping_cart,
        ];

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: icons.length,
          itemBuilder: (context, index) {
            final icon = icons[index];
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIcon = icon;
                });
                Navigator.pop(context);
              },
              child: CircleAvatar(
                backgroundColor: Colors.blueGrey.shade600,
                radius: 28,
                child: Icon(icon, color: Colors.white, size: 30),
              ),
            );
          },
        );
      },
    );
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      debugPrint("✅ تم الحفظ:");
      debugPrint("الاسم: ${_nameController.text}");
      debugPrint("الرصيد: ${_balanceController.text}");
      debugPrint("العملة: ${_currencyController.text}");
      debugPrint("رابط البنك: ${_bankLinkController.text}");
      debugPrint("التسوية: ${_settlementController.text}");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "حساب دفع",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            "إلغاء",
            style: TextStyle(color: Colors.red, fontSize: 16),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saveForm,
            child: const Text(
              "حفظ",
              style: TextStyle(color: Colors.green, fontSize: 16),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // اختيار الأيقونة
            Center(
              child: GestureDetector(
                onTap: _openIconPicker,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.blueGrey.shade700,
                      child: Icon(_selectedIcon, size: 40, color: Colors.amber),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "اختر أيقونة",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // الاسم
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "الاسم",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white12,
              ),
              validator: (value) =>
                  (value == null || value.isEmpty) ? "الاسم مطلوب" : null,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),

            // الرصيد
            TextFormField(
              controller: _balanceController,
              decoration: const InputDecoration(
                labelText: "الرصيد",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white12,
              ),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),

            // العملة
            TextFormField(
              controller: _currencyController,
              decoration: const InputDecoration(
                labelText: "العملة",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white12,
              ),
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),

            // رابط البنك
            TextFormField(
              controller: _bankLinkController,
              decoration: const InputDecoration(
                labelText: "رابط حساب البنك",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white12,
              ),
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 12),

            // التسوية
            TextFormField(
              controller: _settlementController,
              decoration: const InputDecoration(
                labelText: "التسوية",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white12,
              ),
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),

      // زر خدمات بنكية الانترنت
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton.icon(
          onPressed: () {
            debugPrint("تم الضغط على خدمات بنكية الانترنت");
          },
          icon: const Icon(Icons.language, color: Colors.white),
          label: const Text(
            "خدمات بنكية الانترنت",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey.shade700,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}
