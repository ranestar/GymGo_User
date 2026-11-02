import 'package:flutter/material.dart';
import 'gym_detail_page.dart';

class DiscoverScreen extends StatefulWidget {
  final bool isDarkMode;
  const DiscoverScreen({super.key, required this.isDarkMode});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final TextEditingController _searchController = TextEditingController();
  String activeLocation = 'Mumbai (Current Location)';

  // പാർട്ണർ ജിമ്മുകളുടെ സാമ്പിൾ ലിസ്റ്റ് (ലൊക്കേഷൻ അനുസരിച്ച് മാറുന്നത്)
  final List<Map<String, String>> allGyms = [
    {
      'name': 'Urban Fitness',
      'location': 'Andheri West, Mumbai',
      'price': '₹120/Visit',
      'details': 'AC, Shower, Premium Equipment',
      'rating': '4.5',
      'image':
          'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300&auto=format&fit=crop',
    },
    {
      'name': 'FitLife Gym',
      'location': 'Bandra West, Mumbai',
      'price': '₹150/Visit',
      'details': 'AC, Cardio Zone, CrossFit',
      'rating': '4.3',
      'image':
          'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=300&auto=format&fit=crop',
    },
    {
      'name': 'Iron Core Fitness',
      'location': 'Powai, Mumbai',
      'price': '₹140/Visit',
      'details': 'Open 24/7, Strength Training',
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=300&auto=format&fit=crop',
    },
  ];

  void _fetchCurrentLocation() {
    setState(() {
      activeLocation = 'Andheri West, Mumbai';
      _searchController.text = activeLocation;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Fetched current location successfully!')),
    );
  }

  void _searchLocation() {
    if (_searchController.text.isNotEmpty) {
      setState(() {
        activeLocation = _searchController.text;
      });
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
          'Discover Gyms',
          style: TextStyle(
              color: textColor, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ലൊക്കേഷൻ സെർച്ച് ബാർ
            TextField(
              controller: _searchController,
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: 'Search area, city or locality...',
                hintStyle: TextStyle(color: subTextColor),
                filled: true,
                fillColor: cardColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                prefixIcon: Icon(Icons.search, color: subTextColor),
                suffixIcon: IconButton(
                  icon:
                      const Icon(Icons.arrow_forward, color: Colors.blueAccent),
                  onPressed: _searchLocation,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // യൂസ് യുവർ കറന്റ് ലൊക്കേഷൻ ബട്ടൺ
            OutlinedButton.icon(
              onPressed: _fetchCurrentLocation,
              icon: const Icon(Icons.my_location, size: 16),
              label: const Text('Use Your Current Location'),
              style: OutlinedButton.styleFrom(
                foregroundColor: textColor,
                minimumSize: const Size(double.infinity, 42),
                side: BorderSide(color: borderColor),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 20),

            // റിസൾട്ട് ഹെഡിങ്
            Text(
              'Partner Gyms near $activeLocation',
              style: TextStyle(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ജിമ്മുകളുടെ ലിസ്റ്റ് (നീണ്ടു വരുന്ന രീതിയിൽ)
            Expanded(
              child: ListView.builder(
                itemCount: allGyms.length,
                itemBuilder: (context, index) {
                  final gym = allGyms[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GymDetailPage(
                            gymName: '${gym['name']} (${gym['location']})',
                            gymPrice: gym['price']!,
                            gymDetails: gym['details']!,
                            gymRating: gym['rating']!,
                            gymImageUrl: gym['image']!,
                            isDarkMode: isDark,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(12)),
                            child: Image.network(
                              gym['image']!,
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    gym['name']!,
                                    style: TextStyle(
                                        color: textColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    gym['location']!,
                                    style: TextStyle(
                                        color: subTextColor, fontSize: 12),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    gym['price']!,
                                    style: const TextStyle(
                                        color: Colors.greenAccent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.star,
                                          color: Colors.amber, size: 12),
                                      const SizedBox(width: 4),
                                      Text(gym['rating']!,
                                          style: TextStyle(
                                              color: subTextColor,
                                              fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
