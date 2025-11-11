import 'package:flutter/material.dart';

import 'add_payment_account_page.dart'; // صفحة إضافة حساب دفع جديد
import 'select_account_page.dart'; // صفحة اختيار الحساب (التي طلبتها سابقاً)

class EditBalancePage extends StatelessWidget {
  const EditBalancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // يجعل اتجاه النصوص من اليمين لليسار
      child: Scaffold(
        backgroundColor: Colors.blueGrey.shade900, // لون خلفية الصفحة
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "الرصيد", // عنوان الصفحة
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          actions: [
            // زر (تم) في الزاوية اليمنى - يرجع إلى الصفحة السابقة
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "تم",
                style: TextStyle(color: Colors.cyan, fontSize: 18),
              ),
            ),
          ],
          // زر (+) في اليسار - يفتح BottomSheet لإضافة حساب جديد
          leading: IconButton(
            icon: const Icon(Icons.add, color: Colors.cyan, size: 28),
            onPressed: () {
              _showAddOptionsBottomSheet(context);
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // بطاقة حسابات الدفع
              _buildBalanceCard(
                context, // تمرير context إلى الدالة
                color: Colors.cyan,
                title: "حسابات دفع",
                balance: "٤٠٠٬٠٠٠ د.ل",
              ),
              const SizedBox(height: 20),
              // بطاقة المحفظة
              _buildBalanceCard(
                context, // تمرير context إلى الدالة
                color: Colors.amber,
                title: "محفظة",
                balance: "٠ د.ل",
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// دالة لبناء بطاقة (Card) تحتوي على العنوان والرصيد
  Widget _buildBalanceCard(
    BuildContext context, { // ✅ أضفنا context هنا كمعامل
    required Color color,
    required String title,
    required String balance,
  }) {
    return Card(
      color: Colors.blueGrey.shade800,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        // أيقونة على اليسار بلون مختلف
        leading: Icon(Icons.account_balance_wallet, color: color, size: 32),

        // العنوان والرصيد
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title, // عنوان البطاقة (مثال: حسابات دفع)
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              balance, // الرصيد
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
        // زر السهم على اليمين لفتح صفحة اختيار الحساب
        trailing: IconButton(
          icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>  SelectAccountPage(accounts: [],),
              ),
            );
          },
        ),
      ),
    );
  }

  /// دالة تظهر BottomSheet عند الضغط على زر +
  void _showAddOptionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.blueGrey.shade800,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return AnimatedPadding(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          padding: MediaQuery.of(context).viewInsets,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.45,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                // خط صغير في الأعلى كعلامة للسحب
                Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "إضافة حساب جديد",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                // خيارات إضافة الحسابات
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 30,
                  runSpacing: 20,
                  children: [
                    _buildAddOption(context, Icons.account_balance, "حساب دفع"),
                    _buildAddOption(context, Icons.credit_card, "بطاقة ائتمان"),
                    _buildAddOption(context, Icons.home_work, "أصل"),
                    _buildAddOption(context, Icons.monetization_on, "دين"),
                    _buildAddOption(
                      context,
                      Icons.wifi_tethering,
                      "خدمات بنكية",
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// دالة لبناء خيار داخل الـ BottomSheet
  Widget _buildAddOption(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context); // إغلاق الـ BottomSheet
        if (label == "حساب دفع") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddPaymentAccountPage(),
            ),
          );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blueGrey.shade700,
            child: Icon(icon, color: Colors.cyan, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'add_payment_account_page.dart';
// import 'select_account_page.dart';

// /// صفحة عرض الرصيد الرئيسية
// /// هنا يتم عرض جميع الحسابات الموجودة مع رصيدها
// class EditBalancePage extends StatefulWidget {
//   const EditBalancePage({super.key});

//   @override
//   State<EditBalancePage> createState() => _EditBalancePageState();
// }

// class _EditBalancePageState extends State<EditBalancePage> {
//   /// قائمة الحسابات
//   /// كل حساب عبارة عن Map يحتوي:
//   /// - title: اسم الحساب
//   /// - balance: الرصيد النصي
//   /// - color: اللون الذي سيميز الحساب
//   List<Map<String, dynamic>> accounts = [
//     {
//       "title": "حسابات دفع",
//       "balance": "٤٠٠٬٠٠٠ د.ل",
//       "color": Colors.cyan,
//     },
//     {
//       "title": "محفظة",
//       "balance": "٠ د.ل",
//       "color": Colors.amber,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       // تحديد اتجاه النصوص ليكون من اليمين لليسار
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.blueGrey.shade900,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           centerTitle: true,
//           title: const Text(
//             "الرصيد",
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           actions: [
//             // زر "تم" لإغلاق الصفحة والرجوع للخلف
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("تم",
//                   style: TextStyle(color: Colors.cyan, fontSize: 18)),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             // تحويل كل حساب إلى بطاقة (Card)
//             children: accounts
//                 .map((account) => _buildBalanceCard(
//                       color: account['color'],
//                       title: account['title'],
//                       balance: account['balance'],
//                     ))
//                 .toList(),
//           ),
//         ),
//       ),
//     );
//   }

//   /// دالة تقوم ببناء بطاقة لكل حساب
//   Widget _buildBalanceCard({
//     required Color color,
//     required String title,
//     required String balance,
//   }) {
//     return Card(
//       color: Colors.blueGrey.shade800,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(Icons.account_balance_wallet, color: color, size: 32),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // اسم الحساب
//             Text(title,
//                 style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white)),
//             const SizedBox(height: 4),
//             // الرصيد
//             Text(balance,
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w500,
//                     color: color)),
//           ],
//         ),
//         // زر السهم الذي ينقلنا لصفحة اختيار الحسابات
//         trailing: IconButton(
//           icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
//           onPressed: () async {
//             // ننتظر النتيجة من صفحة اختيار الحسابات
//             final updatedAccounts = await Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) =>
//                    SelectAccountPage(accounts: List.from(accounts)),
//               ),
//             );

//             // إذا رجعت بيانات جديدة نقوم بتحديث القائمة
//             if (updatedAccounts != null && mounted) {
//               setState(() {
//                 accounts = updatedAccounts;
//               });
//             }
//           },
//         ),
//       ),
//     );
//   }
// }

