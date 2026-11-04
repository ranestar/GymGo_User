import 'package:flutter/material.dart';
import '../../../core/theme/app_theme_palette.dart';

class PassPurchaseScreen extends StatefulWidget {
  final bool isDarkMode;
  const PassPurchaseScreen({super.key, required this.isDarkMode});

  @override
  State<PassPurchaseScreen> createState() => _PassPurchaseScreenState();
}

class _PassPurchaseScreenState extends State<PassPurchaseScreen> {
  int selectedIndex = 0;

  static const List<Map<String, dynamic>> passPlans = [
    {
      'title': 'Single Day Pass',
      'credits': '10 Credits',
      'price': '₹150',
      'popular': false,
    },
    {
      'title': 'Hybrid Monthly Pack',
      'credits': '280 Credits',
      'price': '₹2,499',
      'popular': true,
    },
    {
      'title': 'Power Pack (Quarterly)',
      'credits': '900 Credits',
      'price': '₹6,999',
      'popular': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(widget.isDarkMode);
    final bgColor = palette.background;
    final cardColor = palette.card;
    final textColor = palette.text;
    final subTextColor = palette.subText;
    final borderColor = palette.border;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          'Get Gym Passes & Credits',
          style: TextStyle(
              color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your flexibility plan (Never expires)',
              style: TextStyle(color: subTextColor, fontSize: 14),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: passPlans.length,
                itemBuilder: (context, index) {
                  final plan = passPlans[index];
                  final isSelected = selectedIndex == index;
                  final isPopular = plan['popular'] as bool? ?? false;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? textColor : borderColor,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                plan['title'] as String,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (isPopular)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: textColor,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'BEST VALUE',
                                    style: TextStyle(
                                      color: bgColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                plan['credits'] as String,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                plan['price'] as String,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      widget.isDarkMode ? Colors.white : Colors.black,
                  foregroundColor:
                      widget.isDarkMode ? Colors.black : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Pass Purchased Successfully!')),
                  );
                },
                child: const Text(
                  'Proceed to Checkout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
