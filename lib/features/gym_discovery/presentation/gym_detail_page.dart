import 'package:flutter/material.dart';

class GymDetailPage extends StatefulWidget {
  final String gymName;
  final String gymPrice;
  final String gymDetails;
  final String gymRating;
  final String gymImageUrl;
  final bool isDarkMode;

  const GymDetailPage({
    super.key,
    required this.gymName,
    required this.gymPrice,
    required this.gymDetails,
    required this.gymRating,
    required this.gymImageUrl,
    required this.isDarkMode,
  });

  @override
  State<GymDetailPage> createState() => _GymDetailPageState();
}

class _GymDetailPageState extends State<GymDetailPage> {
  final TextEditingController _reviewController = TextEditingController();

  // ജിം പാർട്ണർ ആപ്പിൽ നിന്ന് സിങ്ക് ചെയ്യുന്ന ഡാറ്റ (ഉദാഹരണത്തിന്)
  final String contactNumber = '+91 98765 43210';
  final String instagramHandle = '@urbanfitness_mumbai';
  final String websiteUrl = 'www.urbanfitnesshybrid.com';

  // സാമ്പിൾ റിവ്യൂസ്
  final List<Map<String, String>> reviews = [
    {
      'user': 'Rahul S.',
      'comment':
          'Clean equipment and great atmosphere for hybrid workers. Highly recommended!',
      'rating': '5.0',
    },
    {
      'user': 'Ananya M.',
      'comment':
          'Easy QR check-in process. Very flexible with the pass system.',
      'rating': '4.5',
    },
  ];

  void _addReview() {
    if (_reviewController.text.isNotEmpty) {
      setState(() {
        reviews.insert(0, {
          'user': 'Current User',
          'comment': _reviewController.text,
          'rating': '5.0',
        });
        _reviewController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Review added successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final bgColor = isDark ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
    final cardColor =
        isDark ? const Color(0xFF121212) : const Color(0xFFF5F5F5);
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white70 : Colors.black54;
    final borderColor = isDark ? Colors.white12 : Colors.black12;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          widget.gymName,
          style: TextStyle(
              color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ജിം ഇമേജ് ഹെഡർ
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Image.network(
                widget.gymImageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.gymName,
                          style: TextStyle(
                              color: textColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: borderColor),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text(widget.gymRating,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.gymPrice,
                    style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.gymDetails,
                    style: TextStyle(color: subTextColor, fontSize: 13),
                  ),
                  const SizedBox(height: 20),

                  // ---------------------------------------------------------
                  // ജിം പാർട്ണർ അപ്ഡേറ്റ് ചെയ്ത കോൺടാക്ട് & സോഷ്യൽ മീഡിയ ലിങ്കുകൾ
                  // ---------------------------------------------------------
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Gym Partner Info & Contact',
                            style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.phone, color: subTextColor, size: 16),
                            const SizedBox(width: 8),
                            Text(contactNumber,
                                style:
                                    TextStyle(color: textColor, fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.camera_alt,
                                color: subTextColor, size: 16),
                            const SizedBox(width: 8),
                            Text(instagramHandle,
                                style:
                                    TextStyle(color: textColor, fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.language, color: subTextColor, size: 16),
                            const SizedBox(width: 8),
                            Text(websiteUrl,
                                style:
                                    TextStyle(color: textColor, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ---------------------------------------------------------
                  // യൂസർ റിവ്യൂസ് & റേറ്റിംഗ്സ് സെക്ഷൻ (ഏറ്റവും അടിയിൽ)
                  // ---------------------------------------------------------
                  Text('User Reviews & Feedback',
                      style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),

                  // റിവ്യൂസ് ലിസ്റ്റ്
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reviews.length,
                    itemBuilder: (context, index) {
                      final review = reviews[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: borderColor),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(review['user']!,
                                    style: TextStyle(
                                        color: textColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12)),
                                Row(
                                  children: [
                                    const Icon(Icons.star,
                                        color: Colors.amber, size: 12),
                                    const SizedBox(width: 2),
                                    Text(review['rating']!,
                                        style: TextStyle(
                                            color: subTextColor, fontSize: 11)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(review['comment']!,
                                style: TextStyle(
                                    color: subTextColor, fontSize: 12)),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // പുതിയ റിവ്യൂ എഴുതാനുള്ള ഇൻപുട്ട് ഫീൽഡ്
                  TextField(
                    controller: _reviewController,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      hintText: 'Write your review about this gym...',
                      hintStyle: TextStyle(color: subTextColor),
                      filled: true,
                      fillColor: cardColor,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: borderColor)),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.send, color: textColor),
                        onPressed: _addReview,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
